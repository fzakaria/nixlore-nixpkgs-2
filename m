From: "David Guibert" <david.guibert@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python: restore subliminal in python3 set
Date: Thu, 13 May 2021 16:22:37 +0000
Message-ID: <122853.patch.6ee84d8df04d@nixpkgs.nixlore.dev>
In-Reply-To: <122853@nixpkgs.nixlore.dev>
References: <122853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122853/commits/6ee84d8df04d36774ef79663e38dc4b48cd4a207
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/subliminal/default.nix | 2 +-
 pkgs/top-level/python-packages.nix                     | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/subliminal/default.nix b/pkgs/development/python-modules/subliminal/default.nix
index 77ddb125a94b..3eef12fbfcdf 100644
--- a/pkgs/development/python-modules/subliminal/default.nix
+++ b/pkgs/development/python-modules/subliminal/default.nix
@@ -16,7 +16,7 @@
 , appdirs
 , rarfile
 , pytz
-, futures
+, futures ? null
 , sympy
 , vcrpy
 , pytest
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c7d9f32ab6fa..7bea6e504c9f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7890,6 +7890,8 @@ in {
 
   subdownloader = callPackage ../development/python-modules/subdownloader { };
 
+  subliminal = callPackage ../development/python-modules/subliminal { };
+
   subunit = callPackage ../development/python-modules/subunit {
     inherit (pkgs) subunit cppunit check;
   };
