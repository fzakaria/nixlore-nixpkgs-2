From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] wiretrustee: 0.3.1 -> 0.3.3
Date: Fri, 08 Oct 2021 21:48:01 +0000
Message-ID: <141032.patch.5a9d9158c006@nixpkgs.nixlore.dev>
In-Reply-To: <141032@nixpkgs.nixlore.dev>
References: <141032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141032/commits/5a9d9158c006e3e732b9e1f2eaf2124d8646bdd1
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/wiretrustee/default.nix | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/networking/wiretrustee/default.nix b/pkgs/tools/networking/wiretrustee/default.nix
index c50b398e4c22..d5544044ab5b 100644
--- a/pkgs/tools/networking/wiretrustee/default.nix
+++ b/pkgs/tools/networking/wiretrustee/default.nix
@@ -7,16 +7,19 @@
 
 buildGoModule rec {
   pname = "wiretrustee";
-  version = "0.3.1";
+  version = "0.3.3";
 
   src = fetchFromGitHub {
     owner = "wiretrustee";
     repo = "wiretrustee";
     rev = "v${version}";
-    sha256 = "0wyi8n29q8gsza6cwwp8qqri8wfp1rlfhizw4y65r0dq3xc7g1wm";
+    sha256 = "sha256-3vBx1QNTgV67Yo0Wn6GKy3QWa9IIEW/9DaHuJ2BEN3M=";
   };
 
-  vendorSha256 = "13yfh3ylm9pyqjrhwdkl8hk5rr7d2bgi6n2xcy1aw1b674fk5713";
+  vendorSha256 = "sha256-BLiunzoUr7FcwfGlwoWXaK1D9NKytinWrV2+bZd+YK8=";
+  patches = [
+    ./log-path.patch
+  ];
 
   ldflags = [
     "-s"
