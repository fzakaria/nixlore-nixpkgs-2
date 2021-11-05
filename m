From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/10] fixup! makeWrapperAuto: init
Date: Fri, 05 Nov 2021 09:15:15 +0000
Message-ID: <144722.patch.663c21116536@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/663c2111653602f6ebba97aa197d8b8cde029a7a
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/make-wrapper-auto/default.nix | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
index 3b6c019686b4..6e8cc12bd094 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
+++ b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
@@ -4,17 +4,13 @@
 , jq
 }:
 
-{
-  # TODO: Will this work? How can I make the act of adding `makeWrapperAuto` to
-  # `nativeBuildInputs` add `./hook.sh`?
-  __functor = makeSetupHook {
-    deps = [ dieHook ];
-    substitutions = {
-      jq = "${lib.getBin jq}/bin/jq";
-    };
-  } ./hook.sh;
-
-  combineWrappersInfo = { envInfo
+(makeSetupHook {
+  deps = [ dieHook ];
+  substitutions = {
+    jq = "${lib.getBin jq}/bin/jq";
+  };
+} ./hook.sh).overrideAttrs(old: {
+  passthru.combineWrappersInfo = { envInfo
     , symlink ? {}
     , buildInputs ? []
     , propagatedBuildInputs ? []
@@ -42,4 +38,4 @@
     ${jq}/bin/jq "." ${envInfoFile} $inputs_wrap_info | sed "s#@out@#$out#g" > $dev/nix-support/wrappers.json
     ${jq}/bin/jq . $dev/nix-support/wrappers.json
   '';
-}
+})
