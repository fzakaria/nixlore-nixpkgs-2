From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] php.extensions.intl: Add missing configure flags.
Date: Sun, 24 Apr 2022 14:58:36 +0000
Message-ID: <170101.patch.b34a6b507446@nixpkgs.nixlore.dev>
In-Reply-To: <170101@nixpkgs.nixlore.dev>
References: <170101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170101/commits/b34a6b507446bd571e5c75979d942c5f681a2af7
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/php-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/php-packages.nix b/pkgs/top-level/php-packages.nix
index 1cc267de7880..8b1e5cd10bd8 100644
--- a/pkgs/top-level/php-packages.nix
+++ b/pkgs/top-level/php-packages.nix
@@ -361,6 +361,7 @@ lib.makeScope pkgs.newScope (self: with self; {
         {
           name = "intl";
           buildInputs = [ icu64 ];
+          configureFlags = [ "--with-icu-dir=${icu64.dev}" ];
           patches = lib.optionals (lib.versionOlder php.version "7.4") [
             (fetchpatch {
               url = "https://github.com/php/php-src/commit/93a9b56c90c334896e977721bfb3f38b1721cec6.patch";
