From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/10] fixup! makeWrapperAuto: init
Date: Fri, 05 Nov 2021 09:15:19 +0000
Message-ID: <144722.patch.f8eaee525bcb@nixpkgs.nixlore.dev>
In-Reply-To: <144722@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722/commits/f8eaee525bcbdbb8af7c25e44816bf1a91ee1a39
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/make-wrapper-auto/default.nix         | 11 ++++++++---
 .../setup-hooks/make-wrapper-auto/hook.sh             | 11 +++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
index 31dec4c47bb3..daaeb9a83a24 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
+++ b/pkgs/build-support/setup-hooks/make-wrapper-auto/default.nix
@@ -30,12 +30,17 @@
     for wrapInfo in ${inputsWrapInfo}; do
       if [[ -f "$wrapInfo" ]]; then
         inputs_wrap_info+=($wrapInfo)
-      else
-        echo did not find file $wrapInfo
       fi
     done
     # TODO: Is this the best way to substitute @out@ with $out?
-    ${jq}/bin/jq "." ${envInfoFile} $inputs_wrap_info | sed "s#@out@#$out#g" > $dev/nix-support/wrappers.json
+    # TODO: How to merge json files according to keys? See:
+    # https://stackoverflow.com/q/69862320/4935114
+    ${jq}/bin/jq "." ${envInfoFile} $inputs_wrap_info | sed \
+      -e "s,@out@,$out,g" \
+      -e "s,@bin@,$bin,g" \
+      -e "s,@lib@,$lib,g" \
+      > $dev/nix-support/wrappers.json
+    # Display the file
     ${jq}/bin/jq . $dev/nix-support/wrappers.json
   '';
 })
diff --git a/pkgs/build-support/setup-hooks/make-wrapper-auto/hook.sh b/pkgs/build-support/setup-hooks/make-wrapper-auto/hook.sh
index e69de29bb2d1..5fe9dca4581a 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper-auto/hook.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper-auto/hook.sh
@@ -0,0 +1,11 @@
+# Here we add wrapPhase to the standard fixup phase so that
+
+# I think this
+fixupOutputHooks+=(wrapAutoHook)
+
+# Read json files from $dev/nix-support/wrappers.json and generate a wrapper.
+# Should makeBinaryWrapper be used by default? see:
+# https://github.com/NixOS/nixpkgs/pull/124556
+wrapAutoHook(){
+
+}
