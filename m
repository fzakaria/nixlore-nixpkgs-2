From: "Nick Cao" <nickcao@nichi.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nodejs{,-slim}_14: drop as it has reached end of life since 2023-04-30
Date: Mon, 17 Jul 2023 05:27:37 +0000
Message-ID: <243908.patch.0362385425d4@nixpkgs.nixlore.dev>
In-Reply-To: <243908@nixpkgs.nixlore.dev>
References: <243908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243908/commits/0362385425d4b202e38a2c90f5d4fd0a0e0a252b
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      | 2 ++
 pkgs/top-level/all-packages.nix | 7 -------
 2 files changed, 2 insertions(+), 7 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 975caf8fb7ac..43813268f02b 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1175,6 +1175,8 @@ mapAliases ({
   nodejs-10_x = nodejs_10; # Added 2022-11-06
   nodejs_12 = throw "nodejs-12_x has been removed. Use a newer version instead."; # Added 2022-07-04
   nodejs-12_x = nodejs_12; # Added 2022-11-06
+  nodejs_14 = throw "nodejs_14 has been removed. Use a newer version instead."; # Added 2023-07-17
+  nodejs-slim_14 = throw "nodejs-slim_14 has been removed. Use a newer version instead."; # Added 2023-07-17
   nodejs-14_x = nodejs_14; # Added 2022-11-06
   nodejs-slim-14_x = nodejs-slim_14; # Added 2022-11-06
   nodejs-16_x = nodejs_16; # Added 2022-11-06
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6194bb7a42aa..d905921d8ba7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9836,13 +9836,6 @@ with pkgs;
 
   nodejs-slim = nodejs-slim_18;
 
-  nodejs_14 = callPackage ../development/web/nodejs/v14.nix {
-    openssl = openssl_1_1;
-  };
-  nodejs-slim_14 = callPackage ../development/web/nodejs/v14.nix {
-    openssl = openssl_1_1;
-    enableNpm = false;
-  };
   nodejs_16 = callPackage ../development/web/nodejs/v16.nix { };
   nodejs-slim_16 = callPackage ../development/web/nodejs/v16.nix {
     enableNpm = false;
