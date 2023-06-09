From: "Atemu" <atemu.main@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] php80: add EOL notice on 23.11
Date: Fri, 09 Jun 2023 18:36:07 +0000
Message-ID: <236904.patch.3057c6c6d32a@nixpkgs.nixlore.dev>
In-Reply-To: <236904@nixpkgs.nixlore.dev>
References: <236904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236904/commits/3057c6c6d32aff4e1d7306b23975b861b0b0d892
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index 6351eacd658e..27ff007f51d4 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -337,6 +337,10 @@ let
             maintainers = teams.php.members;
             platforms = platforms.all;
             outputsToInstall = [ "out" "dev" ];
+            # Will automatically mark php < 8.1 vulnerable with 23.11
+            knownVulnerabilities = optionals ((versionOlder version "8.1") && (isInOldestRelease 2305)) [
+              "PHP 8.0 is reaching its end of life on 2023/11/26 and cannot be supported through the NixOS 23.11 release cycle. https://www.php.net/supported-versions.php"
+            ];
           };
         };
       in
