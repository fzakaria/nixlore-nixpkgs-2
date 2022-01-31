From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php: Some extensions are only available on PHP > 5.6
Date: Mon, 31 Jan 2022 10:47:22 +0000
Message-ID: <157503.patch.0a219f216c35@nixpkgs.nixlore.dev>
In-Reply-To: <157503@nixpkgs.nixlore.dev>
References: <157503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157503/commits/0a219f216c358533fd123c2c6e3a644c3ee7db0e
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index cea65edb41fc..e695a9cddb9d 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -464,6 +464,10 @@ lib.makeScope pkgs.newScope (self: with self; {
           doCheck = false;
         }
         { name = "pcntl"; }
+        {
+          name = "pcov";
+          enable = lib.versionOlder php.version "5.6";
+        }
         { name = "pdo"; doCheck = false; }
         {
           name = "pdo_dblib";
@@ -551,7 +555,11 @@ lib.makeScope pkgs.newScope (self: with self; {
               sha256 = "sha256-EwVb09/zV2vJ8PuyLpKFCovxe6yKct0UBvishZaordM=";
             });
         }
-        { name = "sodium"; buildInputs = [ libsodium ]; }
+        {
+          name = "sodium";
+          buildInputs = [ libsodium ];
+          enable = lib.versionOlder php.version "5.6";
+        }
         { name = "sqlite3"; buildInputs = [ sqlite ]; }
         { name = "sysvmsg"; }
         { name = "sysvsem"; }
