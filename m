From: "William" <31864305+baduhai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] Fixing maintainers for mkDictFromLibreOffice
Date: Thu, 08 Dec 2022 15:14:48 +0000
Message-ID: <205144.patch.9cde46f952ee@nixpkgs.nixlore.dev>
In-Reply-To: <205144@nixpkgs.nixlore.dev>
References: <205144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205144/commits/9cde46f952ee588215b79d107ff9c9daef644903
X-GitHub-Login: baduhai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/hunspell/dictionaries.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index 42457fddbd6d..5ac059c14764 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -266,7 +266,7 @@ let
     , license
     , readmeFile ? "README_${dictFileName}.txt"
     , sourceRoot ? dictFileName
-    , maintainers ? with maintainers; [ vlaci ]
+    , maintainers ? with lib.maintainers; [ vlaci ]
     }:
     mkDict rec {
       pname = "hunspell-dict-${shortName}-libreoffice";
@@ -284,9 +284,8 @@ let
       meta = with lib; {
         homepage = "https://wiki.documentfoundation.org/Development/Dictionaries";
         description = "Hunspell dictionary for ${shortDescription} from LibreOffice";
-        license = license;
-        maintainers = maintainers;
         platforms = platforms.all;
+        inherit license maintainers;
       };
     };
 
