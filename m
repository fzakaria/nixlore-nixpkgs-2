From: "Maciej Lewkowicz" <76665259+c0d33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Added cleanup comment for next update
Date: Sun, 06 Jun 2021 20:40:08 +0000
Message-ID: <126008.patch.a366e1c7a59c@nixpkgs.nixlore.dev>
In-Reply-To: <126008@nixpkgs.nixlore.dev>
References: <126008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126008/commits/a366e1c7a59cc6db3813c37fa770bd3197115699
X-GitHub-Login: c0d33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reminder to remove postPatch after the next update.
---
 pkgs/applications/networking/gns3/server.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index a8135ac5dab9..4d621cf118bd 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -22,6 +22,7 @@ in python.pkgs.buildPythonPackage {
     sha256 = sha256Hash;
   };
 
+  # postPatch replacements should be removed on the update.
   postPatch = ''
     substituteInPlace requirements.txt \
       --replace "aiohttp==3.6.2" "aiohttp>=3.6.2" \
