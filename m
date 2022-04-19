From: "Christian Luetke Stetzkamp" <clkamp@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "rcs: fix build w/glibc-2.34"
Date: Tue, 19 Apr 2022 09:28:35 +0000
Message-ID: <169299.patch.a8d61ae53092@nixpkgs.nixlore.dev>
In-Reply-To: <169299@nixpkgs.nixlore.dev>
References: <169299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169299/commits/a8d61ae53092520faba23759d90b8e42f32fbb17
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 96418eb0e78ccce10d8c9e07457fa0c754cb04e8.

Patch is not needed anymore.
---
 pkgs/applications/version-management/rcs/default.nix | 8 --------
 1 file changed, 8 deletions(-)

diff --git a/pkgs/applications/version-management/rcs/default.nix b/pkgs/applications/version-management/rcs/default.nix
index 6982bd43b263..d46a67a8601e 100644
--- a/pkgs/applications/version-management/rcs/default.nix
+++ b/pkgs/applications/version-management/rcs/default.nix
@@ -9,14 +9,6 @@ stdenv.mkDerivation rec {
     sha256 = "sha256-Q93+EHJKi4XiRo9kA7YABzcYbwHmDgvWL95p2EIjTMU=";
   };
 
-  patches = [
-    # glibc 2.34 compat
-    (fetchpatch {
-      url = "https://src.fedoraproject.org/rpms/rcs/raw/f8e07cd37f4abfb36e37d41852bb8f9e234d3fb1/f/rcs-5.10.0-SIGSTKSZ.patch";
-      sha256 = "sha256-mc6Uye9mdEsLBcOnf1m1TUb1BV0ncNU//iKBpLGBjho=";
-    })
-  ];
-
   ac_cv_path_ED = "${ed}/bin/ed";
   DIFF = "${diffutils}/bin/diff";
   DIFF3 = "${diffutils}/bin/diff3";
