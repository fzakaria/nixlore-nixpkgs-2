From: "Maciej Lewkowicz" <76665259+c0d33p@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] condition in py-cpuinfo changed to >=
Date: Sun, 06 Jun 2021 20:40:07 +0000
Message-ID: <126008.patch.c895c3bcc13a@nixpkgs.nixlore.dev>
In-Reply-To: <126008@nixpkgs.nixlore.dev>
References: <126008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126008/commits/c895c3bcc13a600d0926fb49ee955791cf8cadd2
X-GitHub-Login: c0d33p
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the permission for higher versions >= allows to install the server.
---
 pkgs/applications/networking/gns3/server.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/gns3/server.nix b/pkgs/applications/networking/gns3/server.nix
index b0d215c47bb4..a8135ac5dab9 100644
--- a/pkgs/applications/networking/gns3/server.nix
+++ b/pkgs/applications/networking/gns3/server.nix
@@ -24,7 +24,8 @@ in python.pkgs.buildPythonPackage {
 
   postPatch = ''
     substituteInPlace requirements.txt \
-      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2"
+      --replace "aiohttp==3.6.2" "aiohttp>=3.6.2" \
+      --replace "py-cpuinfo==7.0.0" "py-cpuinfo>=7.0.0"
   '';
 
   propagatedBuildInputs = with python.pkgs; [
