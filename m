From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] add debugging info
Date: Fri, 07 Apr 2023 08:23:41 +0000
Message-ID: <225129.patch.5c9e697544ed@nixpkgs.nixlore.dev>
In-Reply-To: <225129@nixpkgs.nixlore.dev>
References: <225129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225129/commits/5c9e697544edc29cc9878cf72ddaf544bebc362f
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/phpactor/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/tools/phpactor/default.nix b/pkgs/development/tools/phpactor/default.nix
index 01a4ad49c97b..2bd82b8aaef1 100644
--- a/pkgs/development/tools/phpactor/default.nix
+++ b/pkgs/development/tools/phpactor/default.nix
@@ -26,6 +26,9 @@ stdenvNoCC.mkDerivation rec {
 
     composer install --no-interaction --optimize-autoloader --no-dev --no-scripts
 
+    sha256sum composer.lock
+    cat composer.lock
+
     runHook postBuild
   '';
 
