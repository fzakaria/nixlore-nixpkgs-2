From: "Matt Snider" <matt.snider@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sqitchMysql: init at 1.1.0
Date: Thu, 12 Nov 2020 11:47:12 +0000
Message-ID: <103596.patch.e0497c2c1ff9@nixpkgs.nixlore.dev>
In-Reply-To: <103596@nixpkgs.nixlore.dev>
References: <103596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103596/commits/e0497c2c1ff95fde2160d0efeb210bbbc0c44bbb
X-GitHub-Login: matt-snider
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 551b285d419a..00f3f5e2ef53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16529,6 +16529,12 @@ in
 
   perlcritic = perlPackages.PerlCritic;
 
+  sqitchMysql = callPackage ../development/tools/misc/sqitch {
+    name = "sqitch-mysql";
+    databaseModule = perlPackages.DBDmysql;
+    sqitchModule = perlPackages.AppSqitch;
+  };
+
   sqitchPg = callPackage ../development/tools/misc/sqitch {
     name = "sqitch-pg";
     databaseModule = perlPackages.DBDPg;
