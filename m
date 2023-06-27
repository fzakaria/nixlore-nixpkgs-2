From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wine: allow building with experimental wow64 mode
Date: Tue, 27 Jun 2023 06:52:57 +0000
Message-ID: <240057.patch.51e69b6cafae@nixpkgs.nixlore.dev>
In-Reply-To: <240057@nixpkgs.nixlore.dev>
References: <240057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240057/commits/51e69b6cafaea692e3b788269a8bb262d1537a5b
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Allows running 32-bit applications on 64-bit native Wine, with no 32-bit libs on the system.
Works at least well enough to run pkgsCross.mingw32.hello.
---
 pkgs/applications/emulators/wine/packages.nix | 11 +++++++++++
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 12 insertions(+)

diff --git a/pkgs/applications/emulators/wine/packages.nix b/pkgs/applications/emulators/wine/packages.nix
index dcdb75626de1..21e0db3e7b60 100644
--- a/pkgs/applications/emulators/wine/packages.nix
+++ b/pkgs/applications/emulators/wine/packages.nix
@@ -42,4 +42,15 @@ in with src; {
     platforms = [ "x86_64-linux" ];
     mainProgram = "wine64";
   };
+  wineWow64 = callPackage ./base.nix {
+    pname = "wine-wow64";
+    inherit src version supportFlags patches moltenvk;
+    pkgArches = [ pkgs ];
+    mingwGccs = with pkgsCross; [ mingw32.buildPackages.gcc mingwW64.buildPackages.gcc ];
+    geckos = [ gecko64 ];
+    monos =  [ mono ];
+    configureFlags = [ "--enable-archs=x86_64,i386" ];
+    platforms = [ "x86_64-linux" "x86_64-darwin" ];
+    mainProgram = "wine";
+  };
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b85950f1e450..77e2cb8d97c3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -40414,6 +40414,7 @@ with pkgs;
   winePackages = recurseIntoAttrs (winePackagesFor (config.wine.build or "wine32"));
   wine64Packages = recurseIntoAttrs (winePackagesFor "wine64");
   wineWowPackages = recurseIntoAttrs (winePackagesFor "wineWow");
+  wineWow64Packages = recurseIntoAttrs (winePackagesFor "wineWow64");
 
   wine = winePackages.full;
   wine64 = wine64Packages.full;
