From: "Guillaume Girol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.openexr: fix build
Date: Sat, 12 Dec 2026 21:17:46 +0000
Message-ID: <601538.patch.29fa53578b3e@nixpkgs.nixlore.dev>
In-Reply-To: <601538@nixpkgs.nixlore.dev>
References: <601538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601538/commits/29fa53578b3e21715385b1face7a3bc7a9dc7bec
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 90914ae809317935898f902cf0b235eb297e4978)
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
