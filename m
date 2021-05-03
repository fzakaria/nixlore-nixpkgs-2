From: "Shamrock Lee" <44064051+ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] nix-prefetch-vscode-marketplace, nix-prefetch-openvsx: init at 0.1.0
Date: Mon, 03 May 2021 09:39:38 +0000
Message-ID: <121583.patch.05e94b3812ab@nixpkgs.nixlore.dev>
In-Reply-To: <121583@nixpkgs.nixlore.dev>
References: <121583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121583/commits/05e94b3812abaa04c1aebbaf1bbc25398c99648e
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../commons/nix-prefetch-vsix-lib/default.nix |  64 ++++
 .../nix-prefetch-vsix-lib.sh                  | 362 ++++++++++++++++++
 .../openvsx/nix-prefetch-openvsx/default.nix  |  66 ++++
 .../nix-prefetch-openvsx/nix-prefetch-openvsx | 243 ++++++++++++
 .../default.nix                               |  72 ++++
 .../nix-prefetch-vscode-marketplace           | 159 ++++++++
 pkgs/top-level/all-packages.nix               |   6 +
 7 files changed, 972 insertions(+)
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/default.nix
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/nix-prefetch-vsix-lib.sh
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/default.nix
 create mode 100755 pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/nix-prefetch-openvsx
 create mode 100644 pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/default.nix
 create mode 100755 pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/nix-prefetch-vscode-marketplace

diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/default.nix b/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/default.nix
new file mode 100644
index 000000000000..585d4246b339
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/default.nix
@@ -0,0 +1,64 @@
+{ lib
+, stdenvNoCC
+, shellcheck
+, coreutils
+, curl
+, jq
+, nix
+, unzip
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "nix-prefetch-vsix-lib";
+  version = "0.1.0";
+
+  preferLocalBuild = true;
+
+  src = [
+    ./nix-prefetch-vsix-lib.sh
+  ];
+
+  dontUnpack = true;
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    substitute "$src" "$out/bin/$(stripHash "$src")" \
+      --replace "###PLACEHOLDER_PATH_PREFIXING###" "PATH=\"${lib.makeBinPath [
+        coreutils
+        curl
+        jq
+        nix
+        unzip
+      ]}\''${PATH:+:}\''${PATH-}\"; export PATH"
+    runHook postInstall
+  '';
+
+  doInstallCheck = true;
+
+  installCheckInputs = [
+    shellcheck
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # Run through shellcheck
+    find "$out/bin" -mindepth 1 -type f,l -exec shellcheck --shell=bash "{}" \;
+
+    # Test sourcing
+    (
+      set -eu -o pipefail
+      source "$out/bin/nix-prefetch-vsix-lib.sh"
+    )
+
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "Bash library to construct a VSCode extension fetcher";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ShamrockLee ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/nix-prefetch-vsix-lib.sh b/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/nix-prefetch-vsix-lib.sh
new file mode 100644
index 000000000000..c724cfb0f828
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib/nix-prefetch-vsix-lib.sh
@@ -0,0 +1,362 @@
+# This Bash library contains components to construct a nix-prefetcher of
+# Visual Studio Code extensions in the form of VSIX files
+# in a modular (Makefile-like) way.
+#
+# When writing a prefetcher for an extension registry,
+# Use this derivation as build inputs, source this file by name,
+# and override some functions if need be.
+#
+# A function in the form `prepare_foo`
+# guarentees that the shell variable FOO are assigned with the value needed.
+# Call it (in the main shell, not in the sub-shells) before accessing FOO.
+# This way, each function can be overrided seperately,
+# and only nessesary steps will be executed.
+#
+# A file path is calculated by `prepare_foo_path_expected`
+# and realized by `perpare_foo_path`.
+# For example, calling prepare_vsix_path will realize the .vsix file,
+# and prepare_package_json_path the package.json file.
+#
+# Part of the code is adapted from get_vsixpkg() of the original update_install_exts.sh
+
+###PLACEHOLDER_PATH_PREFIXING###
+
+# Helper to just fail with a message and non-zero exit code.
+function fail {
+    echo "$1" >&2
+    exit 1
+}
+
+# Define a new function named NEW_NAME
+# with the definition of function named OLD_NAME.
+# This provides access to the original function
+# while overriding.
+# See https://mharrison.org/post/bashfunctionoverride/
+function save_function {
+    local OLD_NAME NEW_NAME FUNCTION_COMMAND
+    OLD_NAME="$1"
+    NEW_NAME="$2"
+    FUNCTION_COMMAND=$(declare -f "$OLD_NAME")
+    eval "$NEW_NAME${FUNCTION_COMMAND#"$OLD_NAME"}"
+}
+
+# escape doublequotes ("\""), used to output conformed json strings.
+function escape_doublequotes {
+    local RESULT;
+    RESULT="${1//\\/\\\\}"
+    echo "${RESULT//\"/\\\"/}"
+}
+
+# `shift` command for `QUEUED_ARGS`
+# shellcheck disable=SC2120
+function shift_args {
+    local -i N_SHIFT="${1-1}"
+    QUEUED_ARGS=( "${QUEUED_ARGS[@]:$N_SHIFT}" )
+}
+
+# Split shorthands and re-add them into QUEUED_ARGS
+# -abc -d -> -a -b -c -d
+function manage_shorthands {
+    local STR_RAW="${QUEUED_ARGS[0]:1}"
+    shift_args
+    local -a SUB_ARGS=()
+    local -i i=0;
+    # Parameterized expansions of for loop
+    # doesn't work with 'set -u' (throw unbound variable error)
+    # {1..2} doesn't work with variables as the upper bound
+    # So use 'seq' from 'coreutils'
+    for i in $(seq 0 $((${#STR_RAW} - 1))); do
+        SUB_ARGS+=( "-${STR_RAW:$i:1}" )
+    done
+    QUEUED_ARGS=( "${SUB_ARGS[@]}" "${QUEUED_ARGS[@]}" )
+}
+
+# Quietly but delicately curl down the file, blowing up at the first sign of trouble.
+function download_file {
+    local FILE_PATH="$1"
+    local URL="$2"
+    curl --silent --show-error --fail -L -o "$FILE_PATH" "$URL"
+    if [[ ! -e "$FILE_PATH" ]]; then
+        fail "download_file: $FILE_PATH download failed."
+    fi
+}
+
+# Create a tempdir for the extension download.
+function create_exttmp {
+    EXTTMP=$(mktemp -d -t vscode_exts_XXXXXXXX)
+}
+
+function prepare_exttmp {
+    if [[ -z "${EXTTMP-}" ]]; then
+        fail "create_exttmp must be run first for security reasons"
+    fi
+}
+
+# The publisher part of the extension identifier
+function prepare_vsix_publisher {
+    if [[ -z "${VSIX_PUBLISHER-}" ]]; then
+        fail "VSIX_PUBLISHER: Variable empty or unavailable."
+    fi
+}
+
+# The name part of the extension identifier
+function prepare_vsix_name {
+    if [[ -z "${VSIX_NAME-}" ]]; then
+        fail "VSIX_NAME: Variable empty or unavailable."
+    fi
+}
+
+# The specified version, often default to latest (registry-dependent)
+function prepare_vsix_version_specified {
+    if [[ -z "${VSIX_VERSION_SPECIFIED-}" ]]; then
+        fail "VSIX_VERSION_SPECIFIED: Variable empty or unavailable."
+    fi
+}
+
+# The extension identifier
+function prepare_vsix_fullname {
+    prepare_vsix_publisher
+    prepare_vsix_name
+    VSIX_FULLNAME="$VSIX_PUBLISHER.$VSIX_NAME"
+}
+
+# URL to download the .vsix file
+function prepare_vsix_url {
+    fail "prepare_vsix_url: Bash function not implemented."
+}
+
+# Expected path of the .vsix file
+function prepare_vsix_path_expected {
+    prepare_exttmp
+    prepare_vsix_fullname
+    VSIX_PATH_EXPECTED="$EXTTMP/$VSIX_FULLNAME.zip"
+}
+
+function download_vsix {
+    prepare_vsix_path_expected
+    prepare_vsix_url
+    download_file "$VSIX_PATH_EXPECTED" "$VSIX_URL"
+    VSIX_PATH="$VSIX_PATH_EXPECTED"
+}
+
+# Realized path of the .vsix file
+function prepare_vsix_path {
+    if [[ -z "${VSIX_PATH-}" ]]; then
+        download_vsix
+    fi
+}
+
+# Add the downloadded .vsix file to the Nix store
+function add_vsix_to_store {
+    prepare_vsix_path
+    nix-store --add-fixed sha256 "$VSIX_PATH" >/dev/null
+}
+
+function prepare_hash_format {
+    if [[ -z "${HASH_FORMAT-}" ]]; then
+        HASH_FORMAT="sri"
+    fi
+}
+
+function prepare_hash_algo {
+    if [[ -z "${HASH_ALGO-}" ]]; then
+        HASH_ALGO="sha256"
+    fi
+}
+
+# Calculate the hash
+function prepare_vsix_hash {
+    if [[ -z "${VSIX_HASH-}" ]]; then
+        prepare_vsix_path
+        prepare_hash_format
+        prepare_hash_algo
+        VSIX_HASH=$(nix --extra-experimental-features "nix-command" hash file "--$HASH_FORMAT" --type "$HASH_ALGO" "$VSIX_PATH");
+    fi
+}
+
+function prepare_package_json_path_expected {
+    prepare_exttmp
+    PACKAGE_JSON_PATH_EXPECTED="$EXTTMP/package.json"
+}
+
+function unpack_package_json {
+    prepare_vsix_path
+    prepare_package_json_path_expected
+    unzip -qp "$VSIX_PATH" "extension/package.json" > "$PACKAGE_JSON_PATH_EXPECTED"
+    PACKAGE_JSON_PATH="$PACKAGE_JSON_PATH_EXPECTED"
+}
+
+function prepare_package_json_path {
+    if [[ -z "${PACKAGE_JSON_PATH-}" ]]; then
+        unpack_package_json
+    fi
+}
+
+# Get an attribute from a JSON file and assign to a shell variable.
+# when the shell variable is empty or unset.
+#
+# Use as
+# refget_from_json VARNAME_JSON VARNAME [+]ATTRNAME [EXLCUSION1 [EXCLUSION2 ...] ]
+#
+# Prefix the attribute name with `+`
+# for JSON text output instead of raw string output
+# (omitting `-r` for `jq`).
+#
+# The exclusion arguments, if given,
+# forces the shell variable to be assign as "null"
+# when the extracted value is identical to one of them.
+function refget_from_varname_json {
+    local VARNAME ATTRNAME IS_RAW
+    VARNAME_JSON_PATH="$1"
+    VARNAME="$2"
+    ATTRNAME="$3"
+    IS_RAW=1
+    if [[ -n "${!VARNAME-}" ]]; then
+        return 0
+    fi
+    if [[ "${ATTRNAME::1}" == "+" ]]; then
+        ATTRNAME="${ATTRNAME:1}"
+        IS_RAW=0
+    fi
+    local -a EXCLUSION_ARRAY
+    EXCLUSION_ARRAY=()
+    if (( "$#" > 3 )); then
+        shift 3
+        EXCLUSION_ARRAY=( "$@" )
+    fi
+    local RAWFLAG
+    RAWFLAG=""
+    if (( IS_RAW )); then
+        RAWFLAG="-r"
+    fi
+    "prepare_${VARNAME_JSON_PATH,,}"
+    declare -g "$VARNAME"="$(jq -c $RAWFLAG ".$ATTRNAME" "${!VARNAME_JSON_PATH}")"
+    local EXCLUSION
+    for EXCLUSION in "${EXCLUSION_ARRAY[@]}"; do
+        if [[ "${!VARNAME}" == "$EXCLUSION" ]]; then
+            declare -g "$VARNAME"="null"
+            break
+        fi
+    done
+}
+
+# Get an attribute from package.json and assign to a shell variable.
+# when the shell variable is empty or unset.
+function refget_from_package_json {
+    refget_from_varname_json PACKAGE_JSON_PATH "$@"
+}
+
+function prepare_vsix_version_fetched {
+    refget_from_package_json VSIX_VERSION_FETCHED version
+}
+
+function prepare_vsix_version {
+    if [[ -z "${VSIX_VERSION-}" ]]; then
+        prepare_vsix_version_fetched
+        if \
+            [[ "$VSIX_VERSION_SPECIFIED" != "latest" ]] \
+            && [[ "$VSIX_VERSION_SPECIFIED" != "pre" ]] \
+            && [[ "$VSIX_VERSION_SPECIFIED" != "$VSIX_VERSION_FETCHED" ]] \
+        ; then
+            fail "prepare_vsix_version: Fetched version desn't match the specified vesion"
+        else
+            VSIX_VERSION="$VSIX_VERSION_FETCHED"
+        fi
+    fi
+}
+
+function prepare_meta_description {
+    refget_from_package_json META_DESCRIPTION description ""
+}
+
+function prepare_meta_homepage {
+    refget_from_package_json META_HOMEPAGE homepage ""
+}
+
+function prepare_meta_license_raw {
+    refget_from_package_json META_LICENSE_RAW license ""
+}
+
+function prepare_extensionpack {
+    refget_from_package_json EXTENSIONPACK +extensionPack
+}
+
+# Clean up the temp folder whenever exit
+function cleanup_exttmp {
+    if [[ -n "${EXTTMP-}" ]]; then
+        rm -rf "$EXTTMP"
+        unset EXTTMP
+    fi
+}
+
+# Cleanup function, used by `trap` to execute on `EXIT`
+function cleanup {
+    cleanup_exttmp
+}
+
+# Prepare an associative array DICT_KEY_OUTPUT for keys / variables to print
+function prepare_dict_key_output {
+    declare -g -A DICT_KEY_OUTPUT
+    if ! (set -u; echo "${#DICT_KEY_OUTPUT[@]}") > /dev/null 2>&1; then
+        # Prevent Bash from considering it unbound
+        # https://stackoverflow.com/questions/28055346/bash-unbound-variable-array-script-s3-bash
+        DICT_KEY_OUTPUT=()
+    fi
+    if ! (( "${#DICT_KEY_OUTPUT[@]}" )); then
+        DICT_KEY_OUTPUT["publisher"]=VSIX_PUBLISHER
+        DICT_KEY_OUTPUT["name"]=VSIX_NAME
+        DICT_KEY_OUTPUT["version"]=VSIX_VERSION
+        if ! (( NO_HASH )); then
+            prepare_hash_format
+            if [[ "$HASH_FORMAT" == "sri" ]]; then
+                DICT_KEY_OUTPUT["hash"]=VSIX_HASH
+            else
+                prepare_hash_algo
+                DICT_KEY_OUTPUT["$HASH_ALGO"]=VSIX_HASH
+            fi
+        fi
+        if ! (( NO_META )); then
+            local KEYNAME VARNAME
+            for KEYNAME in description homepage license_raw; do
+                VARNAME="META_${KEYNAME^^}" # Upper case
+                DICT_KEY_OUTPUT["$KEYNAME"]="$VARNAME"
+            done
+            DICT_KEY_OUTPUT["+extensionpack"]=EXTENSIONPACK
+        fi
+    fi
+}
+
+# Print the output
+function print_output {
+    prepare_dict_key_output
+    local RESULT KEYNAME VARNAME
+    # Reverse the keys first,
+    # since Bash associative array's key display order
+    # tends to be the reversal of the specification order.
+    local -a KEYNAME_ARRAY_REVERSED=()
+    for KEYNAME in "${!DICT_KEY_OUTPUT[@]}"; do
+        KEYNAME_ARRAY_REVERSED=( "$KEYNAME" "${KEYNAME_ARRAY_REVERSED[@]}" )
+    done
+    for KEYNAME in "${KEYNAME_ARRAY_REVERSED[@]}"; do
+        # Lower case
+        "prepare_${DICT_KEY_OUTPUT["$KEYNAME"],,}"
+    done
+    RESULT="$(
+        for KEYNAME in "${KEYNAME_ARRAY_REVERSED[@]}"; do
+            VARNAME="${DICT_KEY_OUTPUT["$KEYNAME"]}"
+            VALUE="${!VARNAME}"
+            if [[ "$VALUE" != "null" ]]; then
+                if [[ "${KEYNAME::1}" == "+" ]]; then
+                    echo -n "\"${KEYNAME:1}\": $VALUE, "
+                else
+                    echo -n "\"$KEYNAME\": \"$(escape_doublequotes "$VALUE")\", "
+                fi
+            fi
+        done
+        echo
+    )"
+    # Remove the trailing ", " nd add "{" and "}"
+    [[ -z "$RESULT" ]] || RESULT="${RESULT::-2}"
+    # Run through jq
+    echo "{$RESULT}" | jq
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/default.nix b/pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/default.nix
new file mode 100644
index 000000000000..833eaf56673b
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/default.nix
@@ -0,0 +1,66 @@
+{ stdenvNoCC
+, lib
+, makeWrapper
+, shellcheck
+, bash
+, coreutils
+, curl
+, jq
+, unzip
+, nix
+, nix-prefetch-vsix-lib
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "nix-prefetch-openvsx";
+  version = "0.1.0";
+
+  preferLocalBuild = true;
+
+  src = ./nix-prefetch-openvsx;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bash
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p "$out/bin"
+    install -m 755 -T "$src" "$out/bin/nix-prefetch-openvsx"
+    patchShebangs --host "$out/bin/nix-prefetch-openvsx"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/nix-prefetch-openvsx" \
+      --prefix PATH : "${lib.makeBinPath [
+        nix-prefetch-vsix-lib
+      ]}"
+  '';
+
+  doInstallCheck = true;
+
+  installCheckInputs = [
+    shellcheck
+    nix-prefetch-vsix-lib
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    find "$out/bin" -mindepth 1 -type f,l -exec shellcheck -x -P "$PATH" "{}" \;
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "Prefetch vscode extensions from Open VSX Registry";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ShamrockLee ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/nix-prefetch-openvsx b/pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/nix-prefetch-openvsx
new file mode 100755
index 000000000000..7ce91c371c06
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx/nix-prefetch-openvsx
@@ -0,0 +1,243 @@
+#!/usr/bin/env bash
+
+# Adapt from get_vsixpkg() of the original update_install_exts.sh
+
+set -eu -o pipefail
+
+declare -a QUEUED_ARGS=()
+declare -a NONFLAG_ARGS=()
+
+source nix-prefetch-vsix-lib.sh
+
+DOMAIN="https://open-vsx.org"
+
+function prepare_domain {
+    if [[ -z "${DOMAIN-}" ]]; then
+        fail "DOMAIN: Variable unset or empty."
+    fi
+}
+
+function prepare_meta_json_path_expected {
+    prepare_exttmp
+    prepare_vsix_fullname
+    META_JSON_PATH_EXPECTED="$EXTTMP/${VSIX_FULLNAME}_meta.json"
+}
+
+function prepare_meta_json_path {
+    if [[ -z "${META_JSON_PATH-}" ]]; then
+        prepare_domain
+        prepare_vsix_publisher
+        prepare_vsix_name
+        prepare_vsix_version_specified
+        prepare_meta_json_path_expected
+        local META_JSON_URL
+        META_JSON_URL="$DOMAIN/api/$VSIX_PUBLISHER/$VSIX_NAME/$VSIX_VERSION_SPECIFIED"
+        download_file "$META_JSON_PATH_EXPECTED" "$META_JSON_URL"
+        META_JSON_PATH="$META_JSON_PATH_EXPECTED"
+    fi
+}
+
+function prepare_vsix_version_fetched {
+    if [[ -z "${VSIX_VERSION_FETCHED-}" ]]; then
+        refget_from_varname_json META_JSON_PATH VSIX_VERSION_FETCHED version
+        if [[ "${VSIX_VERSION_FETCHED:-null}" == "null" ]]; then
+            fail "VSIX_VERSION_FETCHED: invalid value ($VSIX_VERSION_FETCHED)"
+        fi
+    fi
+}
+
+function prepare_vsix_url {
+    prepare_domain
+    prepare_vsix_publisher
+    prepare_vsix_name
+    prepare_vsix_version
+    prepare_vsix_fullname
+    VSIX_URL="$DOMAIN/api/$VSIX_PUBLISHER/$VSIX_NAME/$VSIX_VERSION/file/$VSIX_FULLNAME-$VSIX_VERSION.vsix";
+}
+
+function download_package_json {
+    prepare_domain
+    prepare_vsix_publisher
+    prepare_vsix_name
+    prepare_vsix_version
+    local PACKAGE_JSON_URL
+    PACKAGE_JSON_URL="$DOMAIN/api/$VSIX_PUBLISHER/$VSIX_NAME/$VSIX_VERSION/file/package.json"
+    prepare_package_json_path_expected
+    download_file "$PACKAGE_JSON_PATH_EXPECTED" "$PACKAGE_JSON_URL"
+    PACKAGE_JSON_PATH="$PACKAGE_JSON_PATH_EXPECTED"
+}
+
+function prepare_package_json_path {
+    if [[ -z "${PACKAGE_JSON_PATH-}" ]]; then
+        if (( NO_HASH )); then
+            download_package_json
+        else
+            unpack_package_json
+        fi
+    fi
+}
+
+NO_PRINT_DOMAIN=0
+save_function prepare_dict_key_output prepare_dict_key_output_orig
+function prepare_dict_key_output {
+    prepare_dict_key_output_orig
+    if ! (( NO_PRINT_DOMAIN )); then
+        prepare_domain
+        DICT_KEY_OUTPUT[domain]=DOMAIN
+    fi
+}
+
+QUEUED_ARGS=( "$@" )
+
+VSIX_PUBLISHER=""
+VSIX_NAME=""
+VSIX_VERSION=""
+VSIX_VERSION_SPECIFIED=""
+VSIX_VERSION_FETCHED=""
+NO_ADD=0
+NO_HASH=0
+NO_META=0
+
+if [[ "${#QUEUED_ARGS[@]}" -eq 0 ]]; then
+    fail "Expect PUBLISHER and NAME"
+fi
+
+while [[ "${#QUEUED_ARGS[@]}" -gt 0 ]]; do
+    case "${QUEUED_ARGS[0]}" in
+        -h|--help)
+            echo \
+"Usage: nix-prefetch-openvsx [OPTIONS] PUBLISHER NAME VERSION=latest
+
+Fetch the vscode extension from Open VSX Registry
+and print the registryRef (previously \"mktplcRef\") attributes in JSON format
+
+Options:
+  -A, --no-add              Don't add the downloaded VSIX file to the Nix store.
+                            Useful when getting the hash of a large number of files.
+  --base16                  Print the hash in base-16 format.
+  --base32                  Print the hash in base-32 format.
+  --base64                  Print the hash in base-64 format.
+  -h, --help                Print this help and exit.
+  -H, --no-hash             Do not print the nix-hash value of this extension.
+                            If set, nix-prefetch-openvsx will not download
+                            the VSIX file, and will therefore not output the VSIX hash.
+                            If --no-meta isn't set, meta attributes will be fetched
+                            by downloading the \`package.json\` file alone.
+                            This implies \`-A\`.
+  -M, --no-meta             Do not print the meta attributes.
+                            This also prevents the VSIX file to be unpacked.
+  --sri                     Print the hash in SRI format.
+                            This is the default behavior
+  -t, --tmpdir TMPDIR       Specify the directory
+                            to create temporary directories in.
+                            Default to \`\"\${TMPDIR:-/tmp}\"\` by \`mktemp\`
+                            from the environment.
+  --type HASH_ALGO          Specify the hash algorithm.
+                            Default to sha256
+  -u, --domain DOMAIN       Specify the domain of the Open VSX Registry instance.
+                            Default to
+                            $DOMAIN
+  -U, --no-print-domain     Don't print the domain of the Open VSX Registry instance.
+
+If non-flag arguments (PUBLISHER, NAME, VERSION, etc.) happen to start with '-',
+they should be escaped with a '\\' prefix or be added after '--'."
+
+            exit 0
+            ;;
+        -A|--no-add)
+            NO_ADD=1
+            shift_args
+            ;;
+        --base16)
+            HASH_FORMAT="base16"
+            shift_args
+            ;;
+        --base32)
+            HASH_FORMAT="base32"
+            shift_args
+            ;;
+        --base64)
+            HASH_FORMAT="base64"
+            shift_args
+            ;;
+        -H|--no-hash)
+            NO_HASH=1
+            shift_args
+            ;;
+        -M|--no-meta)
+            NO_META=1
+            shift_args
+            ;;
+        --sri)
+            HASH_FORMAT="sri"
+            shift_args
+            ;;
+        -t|--tmpdir)
+            if [[ "${#QUEUED_ARGS[@]}" -lt 2 ]]; then
+                fail "Expect ${QUEUED_ARGS[0]} TMPDIR"
+            fi
+            export TMPDIR="${QUEUED_ARGS[1]}"
+            shift_args 2
+            ;;
+        --type)
+            HASH_ALGO="${QUEUED_ARGS[1]}"
+            shift_args 2
+            ;;
+        -u|--domain)
+            if [[ "$#" -lt 2 ]]; then
+                fail "Expect ${QUEUED_ARGS[0]} DOMAIN"
+            fi
+            DOMAIN="${QUEUED_ARGS[1]}"
+            shift_args 2
+            ;;
+        -U|--no-print-domain)
+            NO_PRINT_DOMAIN=1
+            shift_args
+            ;;
+        -)
+            fail "Unexpected argument ${QUEUED_ARGS[0]}"
+            ;;
+        --)
+            shift_args 1
+            NONFLAG_ARGS+=( "${QUEUED_ARGS[@]}" )
+            QUEUED_ARGS=()
+            ;;
+        --?*)
+            fail "Unexpected argument ${QUEUED_ARGS[0]}"
+            ;;
+        -?*)
+            manage_shorthands
+            ;;
+        \\-*)
+            # If an argument begins with '\-'
+            # Get the second and the following characters
+            # and put into NONFLAG_ARGS
+            NONFLAG_ARGS+=("${QUEUED_ARGS[0]:1}")
+            shift_args 1
+            ;;
+        *)
+            NONFLAG_ARGS+=("${QUEUED_ARGS[0]}")
+            shift_args 1
+            ;;
+    esac
+done
+
+if [[ "${#NONFLAG_ARGS[@]}" -lt 2 ]]; then
+    fail "Expect PUBLISHER and NAME"
+fi
+VSIX_PUBLISHER="${NONFLAG_ARGS[0]}"
+VSIX_NAME="${NONFLAG_ARGS[1]}"
+if [[ "${#NONFLAG_ARGS[@]}" -lt 3 || -z "${NONFLAG_ARGS[2]}" ]]; then
+    VSIX_VERSION_SPECIFIED="latest"
+else
+    VSIX_VERSION_SPECIFIED="${NONFLAG_ARGS[2]}"
+fi
+
+create_exttmp
+trap cleanup EXIT
+
+if ! (( NO_HASH )) && ! (( NO_ADD )); then
+    add_vsix_to_store
+fi
+
+print_output
diff --git a/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/default.nix b/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/default.nix
new file mode 100644
index 000000000000..22f1b78b9318
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/default.nix
@@ -0,0 +1,72 @@
+{ stdenvNoCC
+, lib
+, makeWrapper
+, shellcheck
+, bash
+, coreutils
+, curl
+, jq
+, unzip
+, nix
+, nix-prefetch-vsix-lib
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "nix-prefetch-vscode-marketplace";
+  version = "0.1.0";
+
+  preferLocalBuild = true;
+
+  src = ./nix-prefetch-vscode-marketplace;
+
+  dontUnpack = true;
+
+  nativeBuildInputs = [
+    makeWrapper
+  ];
+
+  buildInputs = [
+    bash
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/bin
+    cp "$src" "$out/bin/nix-prefetch-vscode-marketplace"
+    chmod +x "$out/bin/nix-prefetch-vscode-marketplace"
+    patchShebangs --host "$out/bin/nix-prefetch-vscode-marketplace"
+    runHook postInstall
+  '';
+
+  postFixup = ''
+    wrapProgram "$out/bin/nix-prefetch-vscode-marketplace" \
+      --prefix PATH : "${lib.makeBinPath [
+        coreutils
+        curl
+        jq
+        unzip
+        nix
+        nix-prefetch-vsix-lib
+      ]}"
+  '';
+
+  doInstallCheck = true;
+
+  installCheckInputs = [
+    shellcheck
+    nix-prefetch-vsix-lib
+  ];
+
+  installCheckPhase = ''
+    runHook preInstallCheck
+    find "$out/bin" -mindepth 1 -type f,l -exec shellcheck -x -P "$PATH" "{}" \;
+    runHook postInstallCheck
+  '';
+
+  meta = with lib; {
+    description = "Prefetch vscode extensions from the official marketplace";
+    license = licenses.mit;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ ShamrockLee ];
+  };
+}
diff --git a/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/nix-prefetch-vscode-marketplace b/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/nix-prefetch-vscode-marketplace
new file mode 100755
index 000000000000..01e82f056fed
--- /dev/null
+++ b/pkgs/applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace/nix-prefetch-vscode-marketplace
@@ -0,0 +1,159 @@
+#!/usr/bin/env bash
+
+# Adapt from get_vsixpkg() of the original update_install_exts.sh
+
+set -eu -o pipefail
+
+declare -a QUEUED_ARGS=()
+declare -a NONFLAG_ARGS=()
+
+source nix-prefetch-vsix-lib.sh
+
+function prepare_vsix_url {
+    prepare_vsix_publisher
+    prepare_vsix_name
+    prepare_vsix_version_specified
+    VSIX_URL="https://$VSIX_PUBLISHER.gallery.vsassets.io/_apis/public/gallery/publisher/$VSIX_PUBLISHER/extension/$VSIX_NAME/$VSIX_VERSION_SPECIFIED/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage"
+}
+
+QUEUED_ARGS=( "$@" )
+
+VSIX_PUBLISHER=""
+VSIX_NAME=""
+VSIX_VERSION=""
+VSIX_VERSION_SPECIFIED=""
+VSIX_VERSION_FETCHED=""
+NO_ADD=0
+NO_HASH=0
+NO_META=0
+
+if [[ "${#QUEUED_ARGS[@]}" -eq 0 ]]; then
+    fail "Expect PUBLISHER and NAME"
+fi
+
+while [[ "${#QUEUED_ARGS[@]}" -gt 0 ]]; do
+    case "${QUEUED_ARGS[0]}" in
+        -h|--help)
+            echo \
+"Usage: nix-prefetch-vscode-marketplace [OPTIONS] PUBLISHER NAME VERSION=latest
+
+Fetch the vscode extension from the official marketplace
+and print the registryRef (previously \"mktplcRef\") attributes in JSON format
+
+Options:
+  -A, --no-add              Don't add the downloaded VSIX file to the Nix store.
+                            Useful when getting the hash of a large number of files.
+  --base16                  Print the hash in base-16 format.
+  --base32                  Print the hash in base-32 format.
+  --base64                  Print the hash in base-64 format.
+  -h, --help                Print this help and exit.
+  -H, --no-hash             Do not print the nix-hash value of this extension.
+                            Since the current way to get the extension version
+                            from the vscode marketplace
+                            is to download and extract the VSIX file
+                            this will not save the fetching time
+                            as it does for the Open VSX Registry.
+			    This implies \`-A\`.
+  -M, --no-meta             Do not print the meta parameters of this extension.
+                            This will not save the fetching and extracting time
+                            since extension version is also inside package.json
+  --sri                     Print the hash in SRI format.
+                            This is the default behavior
+  -t, --tmpdir TMPDIR       Specify the directory
+                            to create temporary directories in.
+                            Default to \`\"\${TMPDIR:-/tmp}\"\` by \`mktemp\`
+                            from the environment.
+  --type HASH_ALGO          Specify the hash algorithm.
+                            Default to sha256
+
+If non-flag arguments (PUBLISHER, NAME, VERSION, etc.) happen to start with '-',
+they should be escaped with a '\\' prefix or be added after '--'."
+
+            exit 0
+            ;;
+        -A|--no-add)
+            NO_ADD=1
+            shift_args
+            ;;
+        --base16)
+            HASH_FORMAT="base16"
+            shift_args
+            ;;
+        --base32)
+            HASH_FORMAT="base32"
+            shift_args
+            ;;
+        --base64)
+            HASH_FORMAT="base64"
+            shift_args
+            ;;
+        -H|--no-hash)
+            NO_HASH=1
+            shift_args
+            ;;
+        -M|--no-meta)
+            NO_META=1
+            shift_args
+            ;;
+        --sri)
+            HASH_FORMAT="sri"
+            shift_args
+            ;;
+        -t|--tmpdir)
+            if [[ "${#QUEUED_ARGS[@]}" -lt 2 ]]; then
+                fail "Expect ${QUEUED_ARGS[0]} TMPDIR"
+            fi
+            export TMPDIR="${QUEUED_ARGS[1]}"
+            shift_args 2
+            ;;
+        --type)
+            HASH_ALGO="${QUEUED_ARGS[1]}"
+            shift_args 2
+            ;;
+        -)
+            fail "Unexpected argument ${QUEUED_ARGS[0]}"
+            ;;
+        --)
+            shift_args 1
+            NONFLAG_ARGS+=( "${QUEUED_ARGS[@]}" )
+            QUEUED_ARGS=()
+            ;;
+        --?*)
+            fail "Unexpected argument ${QUEUED_ARGS[0]}"
+            ;;
+        -?*)
+            manage_shorthands
+            ;;
+        \\-*)
+            # If an argument begins with '\-'
+            # Get the second and the following characters
+            # and put into NONFLAG_ARGS
+            NONFLAG_ARGS+=("${QUEUED_ARGS[0]:1}")
+            shift_args 1
+            ;;
+        *)
+            NONFLAG_ARGS+=("${QUEUED_ARGS[0]}")
+            shift_args 1
+            ;;
+    esac
+done
+
+if [[ "${#NONFLAG_ARGS[@]}" -lt 2 ]]; then
+    fail "Expect PUBLISHER and NAME"
+fi
+VSIX_PUBLISHER="${NONFLAG_ARGS[0]}"
+VSIX_NAME="${NONFLAG_ARGS[1]}"
+if [[ "${#NONFLAG_ARGS[@]}" -lt 3 || -z "${NONFLAG_ARGS[2]}" ]]; then
+    VSIX_VERSION_SPECIFIED="latest"
+else
+    VSIX_VERSION_SPECIFIED="${NONFLAG_ARGS[2]}"
+fi
+
+create_exttmp
+trap cleanup EXIT
+
+if ! (( NO_HASH )) && ! (( NO_ADD )); then
+    add_vsix_to_store
+fi
+
+print_output
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 5e55b57c40d4..ab341aad7ace 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -36665,6 +36665,12 @@ with pkgs;
   nix-prefetch-github = with python3Packages;
     toPythonApplication nix-prefetch-github;
 
+  nix-prefetch-openvsx = callPackage ../applications/editors/vscode/extension-registries/openvsx/nix-prefetch-openvsx { };
+
+  nix-prefetch-vscode-marketplace = callPackage ../applications/editors/vscode/extension-registries/vscode-marketplace/nix-prefetch-vscode-marketplace { };
+
+  nix-prefetch-vsix-lib = callPackage ../applications/editors/vscode/extension-registries/commons/nix-prefetch-vsix-lib { };
+
   inherit (callPackages ../tools/package-management/nix-prefetch-scripts { })
     nix-prefetch-bzr
     nix-prefetch-cvs
