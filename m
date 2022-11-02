From: "Weijia Wang" <9713184+wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/50] updateGolangSysHook: init
Date: Wed, 02 Nov 2022 22:48:31 +0000
Message-ID: <199243.patch.4bbf7792f3e6@nixpkgs.nixlore.dev>
In-Reply-To: <199243@nixpkgs.nixlore.dev>
References: <199243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199243/commits/4bbf7792f3e656aa3e450ce8f65ed6ec14c3a3b8
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../setup-hooks/update-golang-sys-hook.sh          | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix                    |  2 ++
 2 files changed, 16 insertions(+)
 create mode 100644 pkgs/build-support/setup-hooks/update-golang-sys-hook.sh

diff --git a/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh b/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
new file mode 100644
index 000000000000..f6c5cca8321c
--- /dev/null
+++ b/pkgs/build-support/setup-hooks/update-golang-sys-hook.sh
@@ -0,0 +1,14 @@
+preConfigureHooks+=(_updateGolangSys)
+
+_updateGolangSys() {
+    sed -i '/golang.org\/x\/sys/d' go.mod
+    cat >>go.mod <<EOF
+require (
+    golang.org/x/sys v0.0.0-20220731174439-a90be440212d // indirect
+)
+EOF
+    cat >>go.sum <<EOF
+golang.org/x/sys v0.0.0-20220731174439-a90be440212d h1:Sv5ogFZatcgIMMtBSTTAgMYsicp25MXBubjXNDKwm80=
+golang.org/x/sys v0.0.0-20220731174439-a90be440212d/go.mod h1:oPkhp1MJrh7nUepCBck5+mAzfO9JrbApNNgaTdGDITg=
+EOF
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2241ecf0f600..e65372f96911 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1035,6 +1035,8 @@ with pkgs;
     meta.platforms = lib.platforms.darwin;
   } ../build-support/setup-hooks/fix-darwin-dylib-names.sh;
 
+  updateGolangSysHook = makeSetupHook { } ../build-support/setup-hooks/update-golang-sys-hook.sh;
+
   writeDarwinBundle = callPackage ../build-support/make-darwin-bundle/write-darwin-bundle.nix { };
 
   desktopToDarwinBundle = makeSetupHook {
