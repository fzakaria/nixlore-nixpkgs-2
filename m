From: "Rouven Czerwinski" <rouven@czerwinskis.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] cc-wrapper: disable dynamic linker for darwin
Date: Mon, 21 Dec 2020 16:50:15 +0000
Message-ID: <107336.patch.f6584a38440b@nixpkgs.nixlore.dev>
In-Reply-To: <107336@nixpkgs.nixlore.dev>
References: <107336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107336/commits/f6584a38440bddc6116097de48e805ceacffa352
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Disable the dynamic linker if the platform is darwin. On darwin the
dynamic linker cannot be passed using the -dynamic-linker argument, but
needs to be explicitly set via environment variables. Passing the linker
via -dynamic-linker results in an error:

  ld: unknown option: -dynamic-linker=/usr/lib/dyld

Pass a isdarwin variable to the build script and disable the linker on
darwin systems.
---
 pkgs/build-support/cc-wrapper/cc-wrapper.sh | 4 ++++
 pkgs/build-support/cc-wrapper/default.nix   | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/build-support/cc-wrapper/cc-wrapper.sh b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
index 1c60beb9bf57..2ff8bb9d2f0e 100644
--- a/pkgs/build-support/cc-wrapper/cc-wrapper.sh
+++ b/pkgs/build-support/cc-wrapper/cc-wrapper.sh
@@ -30,6 +30,10 @@ cppInclude=1
 cInclude=1
 setDynamicLinker=1
 
+if [[ "@isdarwin@" = "1" ]]; then
+    setDynamicLinker=0
+fi
+
 expandResponseParams "$@"
 declare -i n=0
 nParams=${#params[@]}
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index ad9d2e1b8416..9bde058c12dc 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -154,6 +154,7 @@ stdenv.mkDerivation {
         local dst="$1"
         local wrapper="$2"
         export prog="$3"
+        export isdarwin="${toString targetPlatform.isDarwin or false}"
         substituteAll "$wrapper" "$out/bin/$dst"
         chmod +x "$out/bin/$dst"
       }
