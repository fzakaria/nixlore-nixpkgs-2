From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] haxe_4_0: init at 4.0.5
Date: Tue, 30 Mar 2021 22:17:52 +0000
Message-ID: <118112.patch.cfc59981c4ee@nixpkgs.nixlore.dev>
In-Reply-To: <118112@nixpkgs.nixlore.dev>
References: <118112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118112/commits/cfc59981c4eea0a3d8245f521096f536ef3e69fb
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/haxe/default.nix | 4 ++++
 pkgs/top-level/all-packages.nix             | 1 +
 2 files changed, 5 insertions(+)

diff --git a/pkgs/development/compilers/haxe/default.nix b/pkgs/development/compilers/haxe/default.nix
index 8d3e034182b8..cd64c282b74c 100644
--- a/pkgs/development/compilers/haxe/default.nix
+++ b/pkgs/development/compilers/haxe/default.nix
@@ -126,6 +126,10 @@ in {
       sed -i -re 's!(let +prefix_path += +).*( +in)!\1"'"$out/"'"\2!' src/main.ml
     '';
   };
+  haxe_4_0 = generic {
+    version = "4.0.5";
+    sha256 = "0f534pchdx0m057ixnk07ab4s518ica958pvpd0vfjsrxg5yjkqa";
+  };
   haxe_4_1 = generic {
     version = "4.1.5";
     sha256 = "0rns6d28qzkbai6yyws08yzbyvxfn848nj0fsji7chdi0y7pzzj0";
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 60254c39216b..ff6fa4dffea5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10606,6 +10606,7 @@ in
   inherit (callPackage ../development/compilers/haxe { })
     haxe_4_2
     haxe_4_1
+    haxe_4_0
     haxe_3_4
     haxe_3_2
     ;
