From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] wiretrustee: enable tests
Date: Fri, 08 Oct 2021 21:48:02 +0000
Message-ID: <141032.patch.35535a379b02@nixpkgs.nixlore.dev>
In-Reply-To: <141032@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032/commits/35535a379b02ad514195adcc181e9217601edc2d
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wiretrustee/default.nix | 30 +++++++++++--
 .../networking/wiretrustee/log-path.patch     | 43 +++++++++++++++++++
 2 files changed, 70 insertions(+), 3 deletions(-)
 create mode 100644 pkgs/tools/networking/wiretrustee/log-path.patch

diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
index d5544044ab5b..ff9ed8b447a1 100644
--- a/pkgs/tools/networking/wiretrustee/default.nix
+++ b/pkgs/tools/networking/wiretrustee/default.nix
@@ -17,7 +17,10 @@ buildGoModule rec {
   };
 
   vendorSha256 = "sha256-BLiunzoUr7FcwfGlwoWXaK1D9NKytinWrV2+bZd+YK8=";
+
   patches = [
+    # Fails with:
+    # - Failed to write to log, can't make directories for new logfile: mkdir /var: permission denied
     ./log-path.patch
   ];
 
@@ -27,10 +30,31 @@ buildGoModule rec {
     "-X main.version=${version}"
   ];
 
-  # Fails with:
-  # - Failed to write to log, can't make directories for new logfile: mkdir /var: permission denied
-  doCheck = false;
+  #doCheck = false;
+  checkPhase = ''
+    runHook preCheck
+
+    # Failing tests:
+    #
+    # client/cmd:
+    # up_test.go:80: expected wireguard interface wt0 to be created
+    # "TestUp"
+    # "TestUp_Start"
+    #
+    # client/internal:
+    # === RUN   TestEngine_MultiplePeers
+    # level=error msg="failed creating interface wt3: [CreateTUN(\"wt3\") failed; /dev/net/tun does not exist]"
+    #
+    # iface:
+    # iface_test.go:186: CreateTUN("utun1003") failed; /dev/net/tun does not exist
+    # TestUp
+
+    for pkg in $(getGoDirs test | grep -Ev 'client\/cmd|client\/internal|iface'); do
+      buildGoDir test $checkFlags "$pkg"
+    done
 
+    runHook postCheck
+  '';
   passthru.tests.version = testVersion { package = wiretrustee; command = "client version"; };
 
   meta = with lib; {
diff --git a/pkgs/tools/networking/wiretrustee/log-path.patch b/pkgs/tools/networking/wiretrustee/log-path.patch
new file mode 100644
index 000000000000..35f15d6de064
--- /dev/null
+++ b/pkgs/tools/networking/wiretrustee/log-path.patch
@@ -0,0 +1,43 @@
+diff --git a/client/cmd/root.go b/client/cmd/root.go
+index dc5a87a..c1f0b4a 100644
+--- a/client/cmd/root.go
++++ b/client/cmd/root.go
+@@ -42,8 +42,8 @@ func init() {
+ 	stopCh = make(chan int)
+ 	cleanupCh = make(chan struct{})
+ 
+-	defaultConfigPath = "/etc/wiretrustee/config.json"
+-	defaultLogFile = "/var/log/wiretrustee/client.log"
++	defaultConfigPath = "wiretrustee-config.json"
++	defaultLogFile = "wiretrustee-client.log"
+ 	if runtime.GOOS == "windows" {
+ 		defaultConfigPath = os.Getenv("PROGRAMDATA") + "\\Wiretrustee\\" + "config.json"
+ 		defaultLogFile = os.Getenv("PROGRAMDATA") + "\\Wiretrustee\\" + "client.log"
+diff --git a/management/cmd/root.go b/management/cmd/root.go
+index b576106..20ece59 100644
+--- a/management/cmd/root.go
++++ b/management/cmd/root.go
+@@ -38,8 +38,8 @@ func init() {
+ 
+ 	stopCh = make(chan int)
+ 
+-	defaultConfigPath = "/etc/wiretrustee/management.json"
+-	defaultLogFile = "/var/log/wiretrustee/management.log"
++	defaultConfigPath = "wiretrustee-management.json"
++	defaultLogFile = "wiretrustee-management.log"
+ 	if runtime.GOOS == "windows" {
+ 		defaultConfigPath = os.Getenv("PROGRAMDATA") + "\\Wiretrustee\\" + "management.json"
+ 		defaultLogFile = os.Getenv("PROGRAMDATA") + "\\Wiretrustee\\" + "management.log"
+diff --git a/signal/cmd/root.go b/signal/cmd/root.go
+index 0a364a1..5c6f996 100644
+--- a/signal/cmd/root.go
++++ b/signal/cmd/root.go
+@@ -35,7 +35,7 @@ func Execute() error {
+ func init() {
+ 
+ 	stopCh = make(chan int)
+-	defaultLogFile = "/var/log/wiretrustee/signal.log"
++	defaultLogFile = "wiretrustee-signal.log"
+ 	if runtime.GOOS == "windows" {
+ 		defaultLogFile = os.Getenv("PROGRAMDATA") + "\\Wiretrustee\\" + "signal.log"
+ 	}
