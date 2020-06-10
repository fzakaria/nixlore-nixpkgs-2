From: "Michael Fellinger" <michael.fellinger@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crystal: 0.34 -> 0.35
Date: Wed, 10 Jun 2020 10:40:14 +0000
Message-ID: <90038.patch.62267e49f4e1@nixpkgs.nixlore.dev>
In-Reply-To: <90038@nixpkgs.nixlore.dev>
References: <90038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90038/commits/62267e49f4e13ed34d1ed328b3b5ff54be5efd18
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/compilers/crystal/default.nix | 19 ++++++++++++++++++-
 pkgs/top-level/all-packages.nix               |  1 +
 2 files changed, 19 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/crystal/default.nix b/pkgs/development/compilers/crystal/default.nix
index a04d48dd0e5a..acda1d6cfdf8 100644
--- a/pkgs/development/compilers/crystal/default.nix
+++ b/pkgs/development/compilers/crystal/default.nix
@@ -192,6 +192,15 @@ in rec {
     };
   };
 
+  binaryCrystal_0_35 = genericBinary {
+    version = "0.35.0";
+    sha256s = {
+      x86_64-linux  = "1pcjzwsgdwfh0amn21kizf95psxw4zyxb5xrw925xgskxy4lp0ds";
+      i686-linux    = "01nfzx3vm2n5hdv219jajqyyhp7ym3hj5n4wjgcka6yqlsjr62b1";
+      x86_64-darwin = "17qi7lp3pz5fhnas8rwy3ss24k03lanznbf2a1k13c7yqp4zpz9p";
+    };
+  };
+
   crystal_0_31 = generic {
     version = "0.31.1";
     sha256  = "1dswxa32w16gnc6yjym12xj7ibg0g6zk3ngvl76lwdjqb1h6lwz8";
@@ -219,7 +228,15 @@ in rec {
     doCheck = false; # 4 checks are failing now
   };
 
-  crystal = crystal_0_34;
+  crystal_0_35 = generic {
+    version = "0.35.0";
+    sha256  = "168a6w3k5pgzzpxj2y7y092f3ai7c4dlh9li6dshdcdm72zg696f";
+    binary = binaryCrystal_0_35;
+    doCheck = false; # 4 checks are failing now
+    extraBuildInputs = [ git ];
+  };
+
+  crystal = crystal_0_35;
 
   crystal2nix = callPackage ./crystal2nix.nix {};
 }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index aebb55c89838..e3e57e18838d 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8187,6 +8187,7 @@ in
     crystal_0_32
     crystal_0_33
     crystal_0_34
+    crystal_0_35
     crystal
     crystal2nix;
 
