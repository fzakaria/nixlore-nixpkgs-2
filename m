From: "Mirco Bauer" <meebey@meebey.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/builders/images/dockertools: improve shadowSetup example
Date: Tue, 21 Jun 2022 12:30:00 +0000
Message-ID: <178435.patch.086ddfabba84@nixpkgs.nixlore.dev>
In-Reply-To: <178435@nixpkgs.nixlore.dev>
References: <178435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178435/commits/086ddfabba846b36ce7aa51443f1110df96ba736
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The example snippet will fail with this error as it is not self contained and
assumes `shadowSetup` was given:

    $ nix-build docker-image.nix
    error: undefined variable 'shadowSetup' at docker-image.nix:20:7

Instead use the full reference to `shadowSetup` in the example so it will work
as stated.

(cherry picked from commit ac66ff97ed1f86d2ac98e1f49cfff427fe1e526d)
---
 doc/builders/images/dockertools.section.md | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/doc/builders/images/dockertools.section.md b/doc/builders/images/dockertools.section.md
index 458b0b36720f..d7f8741437cc 100644
--- a/doc/builders/images/dockertools.section.md
+++ b/doc/builders/images/dockertools.section.md
@@ -302,7 +302,7 @@ buildImage {
 
   runAsRoot = ''
     #!${pkgs.runtimeShell}
-    ${shadowSetup}
+    ${pkgs.dockerTools.shadowSetup}
     groupadd -r redis
     useradd -r -g redis redis
     mkdir /data
