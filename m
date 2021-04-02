From: "Arnout Engelen" <arnout@bzzt.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opensnitch: 1.3.6 -> 1.4.0
Date: Fri, 02 Apr 2021 15:01:33 +0000
Message-ID: <118329.patch.69727724aa6e@nixpkgs.nixlore.dev>
In-Reply-To: <118329@nixpkgs.nixlore.dev>
References: <118329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118329/commits/69727724aa6e8ff7dcd13829f9af5e2c66c1d993
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/opensnitch/daemon.nix | 31 ++++++++++++++-------
 pkgs/tools/networking/opensnitch/ui.nix     | 11 ++++++--
 2 files changed, 29 insertions(+), 13 deletions(-)

diff --git a/pkgs/tools/networking/opensnitch/daemon.nix b/pkgs/tools/networking/opensnitch/daemon.nix
index d7359ea0e70c..8a8e5379f864 100644
--- a/pkgs/tools/networking/opensnitch/daemon.nix
+++ b/pkgs/tools/networking/opensnitch/daemon.nix
@@ -1,6 +1,8 @@
 { buildGoModule
 , fetchFromGitHub
 , fetchpatch
+, protobuf
+, go-protobuf
 , pkg-config
 , libnetfilter_queue
 , libnfnetlink
@@ -9,37 +11,46 @@
 
 buildGoModule rec {
   pname = "opensnitch";
-  version = "1.3.6";
+  version = "1.4.0-rc.2";
 
   src = fetchFromGitHub {
     owner = "evilsocket";
     repo = "opensnitch";
     rev = "v${version}";
-    sha256 = "sha256-Cgo+bVQQeUZuYYhA1WSqlLyQQGAeXbbNno9LS7oNvhI=";
+    sha256 = "1kj32lc5pksh0r2j4x8ihasch1is8ahxhmd8q49dydm9z64f3nya";
   };
 
   patches = [
-    # https://github.com/evilsocket/opensnitch/pull/384 don't require
-    # a configuration file in /etc
+    # https://github.com/evilsocket/opensnitch/pull/417
+    (fetchpatch {
+      name = "add-gpbpf-to-go.mod";
+      url = "https://github.com/evilsocket/opensnitch/commit/356428b6c9f05447ed3c3ea19b5f507d16fba80a.patch";
+      sha256 = "sha256:0fc9qyj68rmdij2biq01bs7ky0k6hl21pk48gipk6w5l3cg2d085";
+    })
     (fetchpatch {
       name = "dont-require-config-in-etc.patch";
       url = "https://github.com/evilsocket/opensnitch/commit/8a3f63f36aa92658217bbbf46d39e6d20b2c0791.patch";
-      sha256 = "sha256-WkwjKTQZppR0nqvRO4xiQoKZ307NvuUwoRx+boIpuTg=";
+      sha256 = "sha256:0f5r5616wzhwl4qfbgnd9vgrk0j2ca63pldbkrs999hr6hlj6k2s";
     })
   ];
 
   modRoot = "daemon";
 
-  postBuild = ''
-    mv $GOPATH/bin/daemon $GOPATH/bin/opensnitchd
-  '';
+  vendorSha256 = "sha256:13rwmk9asyz92937y7ggmisrmnzwvw6gylb2v5sigfsd5k0mqjxv";
 
-  vendorSha256 = "sha256-LMwQBFkHg1sWIUITLOX2FZi5QUfOivvrkcl9ELO3Trk=";
+  nativeBuildInputs = [ pkg-config protobuf go-protobuf ];
 
-  nativeBuildInputs = [ pkg-config ];
+  preBuild = ''
+    make -C ../proto ../daemon/ui/protocol/ui.pb.go
+  '';
 
   buildInputs = [ libnetfilter_queue libnfnetlink ];
 
+  postBuild = ''
+    mv $GOPATH/bin/daemon $GOPATH/bin/opensnitchd
+  '';
+
+
   meta = with lib; {
     description = "An application firewall";
     homepage = "https://github.com/evilsocket/opensnitch/wiki";
diff --git a/pkgs/tools/networking/opensnitch/ui.nix b/pkgs/tools/networking/opensnitch/ui.nix
index 69b26492282d..a42759a30361 100644
--- a/pkgs/tools/networking/opensnitch/ui.nix
+++ b/pkgs/tools/networking/opensnitch/ui.nix
@@ -6,16 +6,16 @@
 
 python3Packages.buildPythonApplication rec {
   pname = "opensnitch-ui";
-  version = "1.3.6";
+  version = "1.4.0-rc.1";
 
   src = fetchFromGitHub {
     owner = "evilsocket";
     repo = "opensnitch";
     rev = "v${version}";
-    sha256 = "sha256-Cgo+bVQQeUZuYYhA1WSqlLyQQGAeXbbNno9LS7oNvhI=";
+    sha256 = "sha256-UJ46sGdL+YAeb3U9C07tzMpy6FOkLNRq2Z0koF1AL80=";
   };
 
-  nativeBuildInputs = [ wrapQtAppsHook ];
+  nativeBuildInputs = [ python3Packages.pyqt5 wrapQtAppsHook ];
 
   propagatedBuildInputs = with python3Packages; [
     grpcio-tools
@@ -29,6 +29,11 @@ python3Packages.buildPythonApplication rec {
     cd ui
   '';
 
+  preBuild = ''
+    make -C ../proto ../ui/opensnitch/ui_pb2.py
+    pyrcc5 -o opensnitch/resources_rc.py opensnitch/res/resources.qrc
+  '';
+
   preCheck = ''
     export PYTHONPATH=opensnitch:$PYTHONPATH
   '';
