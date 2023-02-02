From: "Abhishek Adhikari" <abhiayush23@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Added elasticsearch8
Date: Thu, 02 Feb 2023 13:19:34 +0000
Message-ID: <214182.patch.ff708a557e17@nixpkgs.nixlore.dev>
In-Reply-To: <214182@nixpkgs.nixlore.dev>
References: <214182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214182/commits/ff708a557e17db72b92ee34c8e7e7ab1032bbd3a
X-GitHub-Login: sith-lord-vader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83fd17549fa4..d5d41e632ab4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6960,6 +6960,7 @@ with pkgs;
   # When updating make sure to update all plugins or they will break!
   elk6Version = "6.8.21";
   elk7Version = "7.17.4";
+  elk8Version = "8.6.1";
 
   elasticsearch6 = callPackage ../servers/search/elasticsearch/6.x.nix {
     util-linux = util-linuxMinimal;
@@ -6974,6 +6975,10 @@ with pkgs;
     util-linux = util-linuxMinimal;
     jre_headless = jdk11_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
   };
+  elasticsearch8 = callPackage ../servers/search/elasticsearch/8.x.nix {
+    util-linux = util-linuxMinimal;
+    jre_headless = jdk11_headless; # TODO: remove override https://github.com/NixOS/nixpkgs/pull/89731
+  };
   elasticsearch = elasticsearch6;
   elasticsearch-oss = elasticsearch6-oss;
 
