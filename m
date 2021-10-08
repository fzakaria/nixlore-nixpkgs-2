From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] wiretrustee: 0.3.0 -> 0.3.1
Date: Fri, 08 Oct 2021 21:48:00 +0000
Message-ID: <141032.patch.9ea12c00d820@nixpkgs.nixlore.dev>
In-Reply-To: <141032@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032/commits/9ea12c00d8206905768cac8d383653cbda5fc0a9
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wiretrustee/default.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
index 7de1a03b56eb..c50b398e4c22 100644
--- a/pkgs/tools/networking/wiretrustee/default.nix
+++ b/pkgs/tools/networking/wiretrustee/default.nix
@@ -1,25 +1,35 @@
 { lib
 , buildGoModule
 , fetchFromGitHub
+, wiretrustee
+, testVersion
 }:
 
 buildGoModule rec {
   pname = "wiretrustee";
-  version = "0.3.0";
+  version = "0.3.1";
 
   src = fetchFromGitHub {
     owner = "wiretrustee";
     repo = "wiretrustee";
     rev = "v${version}";
-    sha256 = "11crspy55kgsqnh64xa4dbmagyiy871q7klzassgpiqlcpbsfz88";
+    sha256 = "0wyi8n29q8gsza6cwwp8qqri8wfp1rlfhizw4y65r0dq3xc7g1wm";
   };
 
   vendorSha256 = "13yfh3ylm9pyqjrhwdkl8hk5rr7d2bgi6n2xcy1aw1b674fk5713";
 
+  ldflags = [
+    "-s"
+    "-w"
+    "-X main.version=${version}"
+  ];
+
   # Fails with:
   # - Failed to write to log, can't make directories for new logfile: mkdir /var: permission denied
   doCheck = false;
 
+  passthru.tests.version = testVersion { package = wiretrustee; command = "client version"; };
+
   meta = with lib; {
     description = "Connect your devices into a single secure private WireGuard-based mesh network";
     homepage = "https://github.com/wiretrustee/wiretrustee";
