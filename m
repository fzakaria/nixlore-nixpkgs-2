From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] go: add isMips64n32 to badTargetPlatforms, isMips to badHostPlatforms
Date: Tue, 25 Jul 2023 06:04:17 +0000
Message-ID: <245322.patch.46e2f4414e4f@nixpkgs.nixlore.dev>
In-Reply-To: <245322@nixpkgs.nixlore.dev>
References: <245322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245322/commits/46e2f4414e4f954b049accbcc47f9bee9743b040
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't build a `go` compiler on MIPS due to lack of bootstrap
binaries.  However, go is in fact capable of emitting code for MIPS,
so we can cross compile to a MIPS target (useful for embedded
routers!).
---
 pkgs/development/compilers/go/1.18.nix | 6 ++++++
 pkgs/development/compilers/go/1.19.nix | 6 ++++++
 pkgs/development/compilers/go/1.20.nix | 6 ++++++
 3 files changed, 18 insertions(+)

diff --git a/pkgs/development/compilers/go/1.18.nix b/pkgs/development/compilers/go/1.18.nix
index de74e99d9bb4..d4ea2d8f082b 100644
--- a/pkgs/development/compilers/go/1.18.nix
+++ b/pkgs/development/compilers/go/1.18.nix
@@ -186,5 +186,11 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = teams.golang.members;
     platforms = platforms.darwin ++ platforms.linux;
+    badHostPlatforms = [
+      lib.systems.inspect.patterns.isMips  # no bootstrap binaries
+    ];
+    badTargetPlatforms = [
+      lib.systems.inspect.patterns.isMips64n32
+    ];
   };
 }
diff --git a/pkgs/development/compilers/go/1.19.nix b/pkgs/development/compilers/go/1.19.nix
index 53da9af55357..91c65355d131 100644
--- a/pkgs/development/compilers/go/1.19.nix
+++ b/pkgs/development/compilers/go/1.19.nix
@@ -186,5 +186,11 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = teams.golang.members;
     platforms = platforms.darwin ++ platforms.linux;
+    badHostPlatforms = [
+      lib.systems.inspect.patterns.isMips  # no bootstrap binaries
+    ];
+    badTargetPlatforms = [
+      lib.systems.inspect.patterns.isMips64n32
+    ];
   };
 }
diff --git a/pkgs/development/compilers/go/1.20.nix b/pkgs/development/compilers/go/1.20.nix
index 18fa8db98792..fbc7f312cde2 100644
--- a/pkgs/development/compilers/go/1.20.nix
+++ b/pkgs/development/compilers/go/1.20.nix
@@ -178,5 +178,11 @@ stdenv.mkDerivation rec {
     license = licenses.bsd3;
     maintainers = teams.golang.members;
     platforms = platforms.darwin ++ platforms.linux;
+    badHostPlatforms = [
+      lib.systems.inspect.patterns.isMips  # no bootstrap binaries
+    ];
+    badTargetPlatforms = [
+      lib.systems.inspect.patterns.isMips64n32
+    ];
   };
 }
