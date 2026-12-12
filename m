From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.openexr: fix build
Date: Sat, 12 Dec 2026 17:18:45 +0000
Message-ID: <601430.patch.90914ae80931@nixpkgs.nixlore.dev>
In-Reply-To: <601430@nixpkgs.nixlore.dev>
References: <601430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601430/commits/90914ae809317935898f902cf0b235eb297e4978
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212171845.fABHgCmTzurKC_XvunO9QExQOWYtXsUafIR-b0hEyK4@z>

---
 pkgs/development/python-modules/openexr/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
index 623d77a33671..19b3ba60835c 100644
--- a/pkgs/development/python-modules/openexr/default.nix
+++ b/pkgs/development/python-modules/openexr/default.nix
@@ -16,9 +16,9 @@ buildPythonPackage {
   inherit (pkgs.openexr) version src;
   pyproject = true;
 
+  # pythonRelaxDeps does not work here, because the problematic dependencies are in build-system
   postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "==" ">="
+    sed -i 's/==[^"]*"/"/g' pyproject.toml
   '';
 
   cmakeFlags = [
