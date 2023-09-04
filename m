From: "Emery Hemingway" <ehmry@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Add fetchEris helper
Date: Mon, 04 Sep 2023 16:17:34 +0000
Message-ID: <253286.patch.d9e4b1b37717@nixpkgs.nixlore.dev>
In-Reply-To: <253286@nixpkgs.nixlore.dev>
References: <253286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253286/commits/d9e4b1b37717da2a1bd190becc0830b24a6c05ae
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://eris.codeberg.page/
---
 doc/builders/fetchers.chapter.md         | 23 +++++++++++++++++
 pkgs/build-support/fetcheris/default.nix | 32 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 ++
 3 files changed, 57 insertions(+)
 create mode 100644 pkgs/build-support/fetcheris/default.nix

diff --git a/doc/builders/fetchers.chapter.md b/doc/builders/fetchers.chapter.md
index ba105764904c4..b4cf0dde6dc5a 100644
--- a/doc/builders/fetchers.chapter.md
+++ b/doc/builders/fetchers.chapter.md
@@ -128,6 +128,29 @@ longer-term.
 
 [Debian revision number]: https://www.debian.org/doc/debian-policy/ch-controlfields.html#version
 
+## `fetchEris` {#fetcheris}
+
+Fetches a file for the given [ERIS URN](https://eris.codeberg.page/). The required arguments are `name`, `urn`, and, `hash`. The optional but recommended arguments are `erisStores` and `alternateInstructions`. This is a list of ERIS store URLS and a message to display if the ERIS URN cannot be resolved.
+
+The `$ERIS_STORE_URL` environmental variable is passed through to the builder and can be used to fetch from a locally configure ERIS store in parallel with `erisStores`.
+
+Note that for any file there is a single convergent (deterministic) URN but an unlimited number of non-convergent URNs. Please use convergent URNs within Nixpkgs and other public repositories so that the convergent encoding can be recreated and propagated.
+
+Example:
+```nix
+{
+  src = fetchEris {
+    name = "null";
+    urn = "urn:eris:BIADFUKDPYKJNLGCVSIIDI3FVKND7MO5AGOCXBK2C4ITT5MAL4LSCZF62B4PDOFQCLLNL7AXXSJFGINUYXVGVTDCQ2V7S7W5S234WFXCJ4";
+    erisStores = [ "coap+tcp://eris.example.org:5683" ];
+    hash = "sha256-47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=";
+    alternateInstructions = ''
+      This URN corresponds to an empty file.
+      Add it manually with "nix-store --add-fixed sha256 $(mktemp)".
+    '';
+  };
+}
+```
 
 ## `fetchsvn` {#fetchsvn}
 
diff --git a/pkgs/build-support/fetcheris/default.nix b/pkgs/build-support/fetcheris/default.nix
new file mode 100644
index 0000000000000..bf796faeb99ed
--- /dev/null
+++ b/pkgs/build-support/fetcheris/default.nix
@@ -0,0 +1,32 @@
+{ stdenvNoCC, eris-go, writeScript }:
+
+{ name, urn, erisStores ? [ ], hash ? "", alternateInstructions ? "", meta ? { }
+, postFetch ? "", preferLocalBuild ? true }:
+
+stdenvNoCC.mkDerivation {
+  inherit name erisStores meta postFetch preferLocalBuild urn;
+  impureEnvVars = [ "ERIS_STORE_URL" ];
+  nativeBuildInputs = [ eris-go ];
+  outputHash = hash;
+  outputHashAlgo = if hash != "" then null else "sha256";
+  outputHashMode = "flat";
+  builder = writeScript "fetcheris-builder.sh" ''
+    if [ -e .attrs.sh ]; then source .attrs.sh; fi
+    source $stdenv/setup
+
+    exit_with_message() {
+    cat << _EOF_ >&2
+    fetchEris failed!
+    ${alternateInstructions}
+    _EOF_
+    exit 1
+    }
+
+    trap exit_with_message ERR
+
+    echo fetch from "$ERIS_STORE_URL" "$erisStores"
+    eris-go get "$ERIS_STORE_URL" "$erisStores" "$urn" > $out
+
+    runHook postFetch
+  '';
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index af5d7756277b6..c1e925fc666f8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -978,6 +978,8 @@ with pkgs;
 
   fetchDockerLayer = callPackage ../build-support/fetchdocker/fetchDockerLayer.nix { };
 
+  fetchEris = callPackage ../build-support/fetcheris { };
+
   fetchfossil = callPackage ../build-support/fetchfossil { };
 
   fetchgit = (callPackage ../build-support/fetchgit {
