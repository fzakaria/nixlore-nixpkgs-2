From: "Aaron Jheng" <wentworth@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httpdump: 20210126-d2e0dea -> unstable-2022-07-27
Date: Sat, 01 Oct 2022 06:44:00 +0000
Message-ID: <193865.patch.67cd3946ee0d@nixpkgs.nixlore.dev>
In-Reply-To: <193865@nixpkgs.nixlore.dev>
References: <193865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193865/commits/67cd3946ee0ddf86bccf91fa3aeda6f2d666716e
X-GitHub-Login: aaronjheng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/httpdump/default.nix | 15 +++++----------
 pkgs/top-level/all-packages.nix          |  5 +----
 2 files changed, 6 insertions(+), 14 deletions(-)

diff --git a/pkgs/tools/security/httpdump/default.nix b/pkgs/tools/security/httpdump/default.nix
index c2e5a62969be..f4ec033ee11c 100644
--- a/pkgs/tools/security/httpdump/default.nix
+++ b/pkgs/tools/security/httpdump/default.nix
@@ -1,22 +1,17 @@
-{ buildGoModule
-, fetchFromGitHub
-, lib
-, libpcap
-}:
+{ lib, buildGoModule, fetchFromGitHub, libpcap }:
 
 buildGoModule rec {
   pname = "httpdump";
-  version = "20210126-${lib.strings.substring 0 7 rev}";
-  rev = "d2e0deadca5f9ec2544cb252da3c450966d1860e";
+  version = "unstable-2022-07-27";
 
   src = fetchFromGitHub {
     owner = "hsiafan";
     repo = pname;
-    inherit rev;
-    sha256 = "0yh8kxy1k23lln09b614limwk9y59r7cn5qhbnzc06ga4mxfczv2";
+    rev = "49c42ed00eb34bec5e1c7926bbf6272f47b7dafb";
+    sha256 = "sha256-Teyg4EjFP2wq8yCV+jGpvUyzpsnJ55oqrOedko1IIcQ=";
   };
 
-  vendorSha256 = "0lb1p63lzn1ngj54bar9add7w0azvgcq3azhv9c5glk3ykv9c3iy";
+  vendorSha256 = "sha256-i18RkxuTyoz6+td1dYi2bGJP6SsZuBd/uRDDqqY04Go=";
 
   propagatedBuildInputs = [ libpcap ];
 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 759468f99774..6fd4c0f05782 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7620,10 +7620,7 @@ with pkgs;
 
   httpdirfs = callPackage ../tools/filesystems/httpdirfs { };
 
-  httpdump = callPackage ../tools/security/httpdump {
-    # pinned due to build failure or vendoring problems. When unpinning double check with: nix-build -A $name.go-modules --rebuild
-    buildGoModule = buildGo117Module;
-  };
+  httpdump = callPackage ../tools/security/httpdump { };
 
   httpie = with python3Packages; toPythonApplication httpie;
 
