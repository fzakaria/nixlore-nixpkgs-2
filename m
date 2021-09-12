From: "zowoq" <59103226+zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flannel: 0.13.0 -> 0.14.0
Date: Sun, 12 Sep 2021 03:43:47 +0000
Message-ID: <137466.patch.49b4af4d0835@nixpkgs.nixlore.dev>
In-Reply-To: <137466@nixpkgs.nixlore.dev>
References: <137466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137466/commits/49b4af4d08355cd7ca018e88ba1c05ae8903d6a2
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/flannel-io/flannel/releases/tag/v0.14.0
---
 pkgs/tools/networking/flannel/default.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/tools/networking/flannel/default.nix b/pkgs/tools/networking/flannel/default.nix
index 86010f4adb91..1de6fa7ddb53 100644
--- a/pkgs/tools/networking/flannel/default.nix
+++ b/pkgs/tools/networking/flannel/default.nix
@@ -1,25 +1,24 @@
-{ lib, buildGoPackage, fetchFromGitHub }:
+{ lib, buildGoModule, fetchFromGitHub }:
 
-with lib;
-
-buildGoPackage rec {
+buildGoModule rec {
   pname = "flannel";
-  version = "0.13.0";
-  rev = "v${version}";
+  version = "0.14.0";
 
-  goPackagePath = "github.com/coreos/flannel";
+  vendorSha256 = null;
 
   src = fetchFromGitHub {
-    inherit rev;
-    owner = "coreos";
+    owner = "flannel-io";
     repo = "flannel";
-    sha256 = "0mmswnaybwpf18h832haapcs5b63wn5w2hax0smm3inldiggsbw8";
+    rev = "v${version}";
+    sha256 = "sha256-W2yXWieHS0IHsz8JQ9Ie8o0tAFwyEGmUZYaMrIfXFxw=";
   };
 
-  meta = {
+  doCheck = false;
+
+  meta = with lib; {
     description = "Network fabric for containers, designed for Kubernetes";
     license = licenses.asl20;
-    homepage = "https://github.com/coreos/flannel";
+    homepage = "https://github.com/flannel-io/flannel";
     maintainers = with maintainers; [johanot offline];
     platforms = with platforms; linux;
   };
