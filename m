From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixUnstable: fix darwin build
Date: Tue, 31 Aug 2021 08:25:40 +0000
Message-ID: <136271.patch.cb9dfc050be9@nixpkgs.nixlore.dev>
In-Reply-To: <136271@nixpkgs.nixlore.dev>
References: <136271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136271/commits/cb9dfc050be9b89cd8a14ba8b1a6a3c60bf8644d
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/package-management/nix/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
index 2348eb48ebfa..cec49861899a 100644
--- a/pkgs/tools/package-management/nix/default.nix
+++ b/pkgs/tools/package-management/nix/default.nix
@@ -240,13 +240,13 @@ in rec {
     #    git diff OLD..NEW -- $(find . -name \*.nix | grep -v test)
     pname = "nix";
     version = "2.4${suffix}";
-    suffix = "pre20210830_${lib.substring 0 7 src.rev}";
+    suffix = "pre20210831_${lib.substring 0 7 src.rev}";
 
     src = fetchFromGitHub {
-      owner = "NixOS";
+      owner = "hercules-ci";
       repo = "nix";
-      rev = "50a35860ee9237d341948437c5f70a7f0987d393";
-      sha256 = "sha256-eljjEPJdLK3aDskF7qX4YM/6KCq+w9nr+IKhrKW/AIQ=";
+      rev = "5d51df2fbe005ae37714541bb13e037e6fe28a81";
+      sha256 = "sha256:0dxz40wjbb851k2j3hixxvvk2z0ykyjhdpyry25cba6r289c560j";
     };
 
     boehmgc = boehmgc_nixUnstable;
