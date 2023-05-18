From: "Elias Naur" <mail@eliasnaur.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] util-linux: use real util-linux package on darwin
Date: Thu, 18 May 2023 21:46:11 +0000
Message-ID: <232713.patch.e3ef6258965f@nixpkgs.nixlore.dev>
In-Reply-To: <232713@nixpkgs.nixlore.dev>
References: <232713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232713/commits/e3ef6258965f14998455259603b5dd2e9d51f83e
X-GitHub-Login: eliasnaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The util-linux on darwin is an alias for unixtools.util-linux which
contains Apple's variants of the tools. However, the tools are not
compatible with util-linux; for example the command line options differ.

A previous change made util-linux buildable on darwin. This change
removes the alias so util-linux is util-linux everywhere. To access
the Apple tools, use unixtools (e.g unixtools.util-linux).
---
 pkgs/top-level/all-packages.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9c5c95f677b7..7419a12dae4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27722,15 +27722,14 @@ with pkgs;
 
   usermount = callPackage ../os-specific/linux/usermount { };
 
-  util-linux = if stdenv.isLinux then callPackage ../os-specific/linux/util-linux { }
-              else unixtools.util-linux;
+  util-linux = callPackage ../os-specific/linux/util-linux { };
 
-  util-linuxMinimal = if stdenv.isLinux then util-linux.override {
+  util-linuxMinimal = util-linux.override {
     nlsSupport = false;
     ncursesSupport = false;
     systemdSupport = false;
     translateManpages = false;
-  } else util-linux;
+  };
 
   v4l-utils = qt5.callPackage ../os-specific/linux/v4l-utils { };
 
