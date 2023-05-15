From: "Rahul Butani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 02:20:15 +0000
Message-ID: <231960.patch.fc42aef2bf65@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960/commits/fc42aef2bf652ec841854dac57703188b16d2a9f
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bintools-wrapper/ld-wrapper.sh            | 20 +++++++++++++++++--
 1 file changed, 18 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
index df5538d4c36a..0e03da13eec4 100644
--- a/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
+++ b/pkgs/build-support/bintools-wrapper/ld-wrapper.sh
@@ -20,6 +20,8 @@ if [ -z "${NIX_BINTOOLS_WRAPPER_FLAGS_SET_@suffixSalt@:-}" ]; then
     source @out@/nix-support/add-flags.sh
 fi
 
+extraAfter=()
+extraBefore=()
 expandResponseParams "$@"
 
 # NIX_LINK_TYPE is set if ld has been called through our cc wrapper. We take
@@ -31,6 +33,21 @@ else
     linkType=$(checkLinkType "${params[@]}")
 fi
 
+# `lld` supports specifying the linker flavor (i.e. gnu, link, ld64, wasm, etc)
+# via the `-flavor` argument:
+# https://github.com/llvm/llvm-project/blob/1ba9ec0d10c8c95216d8d7fc47f028344c1640bb/lld/tools/lld/lld.cpp#L125-L142
+#
+# However, this must be the *first* argument to `lld`. So, if `-flavor` is the
+# first arg in `params`, we hoist it to the front of `extraBefore`:
+if [[ ${#params[@]} -ge 2 ]] && [[ ${params[0]} == "-flavor" ]]; then
+    # As per the link above, only `-flavor <flavor name>` is supported. Not
+    # `--flavor`, `-flavor=...`, `/flavor:...`, etc.
+    linkFlavor="${params[1]}"
+    extraBefore=(-flavor "$linkFlavor" "${extraBefore[@]}")
+
+    params=("${params[@]:2}")
+fi
+
 # Optionally filter out paths not refering to the store.
 if [[ "${NIX_ENFORCE_PURITY:-}" = 1 && -n "${NIX_STORE:-}"
         && ( -z "$NIX_IGNORE_LD_THROUGH_GCC_@suffixSalt@" || -z "${NIX_LINK_TYPE_@suffixSalt@:-}" ) ]]; then
@@ -75,8 +92,7 @@ fi
 
 source @out@/nix-support/add-hardening.sh
 
-extraAfter=()
-extraBefore=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
+extraBefore+=(${hardeningLDFlags[@]+"${hardeningLDFlags[@]}"})
 
 if [ -z "${NIX_LINK_TYPE_@suffixSalt@:-}" ]; then
     extraAfter+=($(filterRpathFlags "$linkType" $NIX_LDFLAGS_@suffixSalt@))
