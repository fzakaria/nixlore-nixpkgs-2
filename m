From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] makeWrapperAuto: init
Date: Fri, 05 Nov 2021 09:15:13 +0000
Message-ID: <144722.patch.9fe101b8e312@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/9fe101b8e312085a9b504c831afa69aa7f8f0bfd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/make-wrapper-auto/default.nix | 45 +++++++++++++++++++
 .../setup-hooks/make-wrapper-auto/hook.sh     |  0
 .../libraries/gstreamer/core/default.nix      |  1 +
 pkgs/top-level/all-packages.nix               |  2 +
 4 files changed, 48 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
 create mode 100644 pkgs/build-support/setup-hooks/make-wrapper-auto/hook.sh

diff --git a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
new file mode 100644
index 000000000000..3b6c019686b4
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
@@ -0,0 +1,45 @@
+{ lib
+, dieHook
+, makeSetupHook
+, jq
+}:
+
+{
+  # TODO: Will this work? How can I make the act of adding `makeWrapperAuto` to
+  # `nativeBuildInputs` add `./hook.sh`?
+  __functor = makeSetupHook {
+    deps = [ dieHook ];
+    substitutions = {
+      jq = "${lib.getBin jq}/bin/jq";
+    };
+  } ./hook.sh;
+
+  combineWrappersInfo = { envInfo
+    , symlink ? {}
+    , buildInputs ? []
+    , propagatedBuildInputs ? []
+  }: let
+    inputsWrapInfo = lib.concatStringsSep " " (
+      builtins.map (input: "${lib.getDev input}/nix-support/wrappers.json") (
+        buildInputs ++ propagatedBuildInputs
+      )
+    );
+    envInfoFile = builtins.toFile "env-info.json" (builtins.toJSON envInfo);
+  in /* bash */ ''
+    # Make sure this evaluates if there are no multiple outputs.
+    mkdir -p $dev/nix-support
+    # TODO: Handle symlink requests
+    local wrapInfo
+    local -a inputs_wrap_info
+    for wrapInfo in ${inputsWrapInfo}; do
+      if [[ -f "$wrapInfo" ]]; then
+        inputs_wrap_info+=($wrapInfo)
+      else
+        echo did not find file $wrapInfo
+      fi
+    done
+    # TODO: Is this the best way to substitute @out@ with $out?
+    ${jq}/bin/jq "." ${envInfoFile} $inputs_wrap_info | sed "s#@out@#$out#g" > $dev/nix-support/wrappers.json
+    ${jq}/bin/jq . $dev/nix-support/wrappers.json
+  '';
+}
diff --git a/pkgs/build-support/setup-hooks/make-wrapper-auto/hook.sh b/pkgs/build-support/setup-hooks/make-wrapper-auto/hook.sh
new file mode 100644
index 000000000000..e69de29bb2d1
diff --git a/pkgs/development/libraries/gstreamer/core/default.nix b/pkgs/development/libraries/gstreamer/core/default.nix
index 9cc1675de3ae..b358b5cf78b7 100644
--- a/pkgs/development/libraries/gstreamer/core/default.nix
+++ b/pkgs/development/libraries/gstreamer/core/default.nix
@@ -17,6 +17,7 @@
 , bash-completion
 , lib
 , CoreServices
+, makeWrapperAuto
 }:
 
 stdenv.mkDerivation rec {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 91bbb33fc153..20caea620ec2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -676,6 +676,8 @@ with pkgs;
   makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
                               ../build-support/setup-hooks/make-wrapper.sh;
 
+  makeWrapperAuto = callPackage ../build-support/setup-hooks/make-wrapper-auto { };
+
   makeModulesClosure = { kernel, firmware, rootModules, allowMissing ? false }:
     callPackage ../build-support/kernel/modules-closure.nix {
       inherit kernel firmware rootModules allowMissing;
