From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] update-source-version: fix error message wording
Date: Fri, 31 Dec 2021 23:23:06 +0000
Message-ID: <153009.patch.97f54c01fdac@nixpkgs.nixlore.dev>
In-Reply-To: <153009@nixpkgs.nixlore.dev>
References: <153009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153009/commits/97f54c01fdac42f8f966685079ba67ca0616e47a
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before the change:
    update-source-version: error: Couldn't figure out where out where to patch in new version in
After the change:
    update-source-version: error: Couldn't figure out a pattern in .nix to patch in new version in
---
 pkgs/common-updater/scripts/update-source-version | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/common-updater/scripts/update-source-version b/pkgs/common-updater/scripts/update-source-version
index 0ac6b3cf8c28..f934a3476b70 100755
--- a/pkgs/common-updater/scripts/update-source-version
+++ b/pkgs/common-updater/scripts/update-source-version
@@ -161,7 +161,7 @@ if [[ $(grep --count --extended-regexp "^\s*(let\b)?\s*$versionKey\s*=\s*\"$oldV
 elif [[ $(grep --count --extended-regexp "^\s*(let\b)?\s*name\s*=\s*\"[^\"]+-$oldVersionEscaped\"" "$nixFile") = 1 ]]; then
     pattern="/\bname\b\s*=/ s|-$oldVersionEscaped\"|-$newVersion\"|"
 else
-    die "Couldn't figure out where out where to patch in new version in '$attr'!"
+    die "Couldn't figure out a pattern in .nix to patch in new version in '$attr'!"
 fi
 
 if [[ "$oldHash" =~ ^(sha256|sha512)[:-] ]]; then
