From: "Guillaume Girol" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/openexr/default.nix
Date: Sat, 12 Dec 2026 17:18:46 +0000
Message-ID: <601430.patch.5819bb4abc6c@nixpkgs.nixlore.dev>
In-Reply-To: <601430@nixpkgs.nixlore.dev>
References: <601430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601430/commits/5819bb4abc6c7aa9f911607b0ddce60703f9f3ea
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Timo Gottszky <Ambossmann27@gmail.com>
---
 pkgs/development/python-modules/openexr/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
index b38254915b711..19b3ba60835cb 100644
--- a/pkgs/development/python-modules/openexr/default.nix
+++ b/pkgs/development/python-modules/openexr/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage {
   inherit (pkgs.openexr) version src;
   pyproject = true;
 
-  # for some reason pythonRelaxDeps has no effect
+  # pythonRelaxDeps does not work here, because the problematic dependencies are in build-system
   postPatch = ''
     sed -i 's/==[^"]*"/"/g' pyproject.toml
   '';
