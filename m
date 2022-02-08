From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] Add temporary build step
Date: Tue, 08 Feb 2022 07:26:16 +0000
Message-ID: <158560.patch.76390b93e573@nixpkgs.nixlore.dev>
In-Reply-To: <158560@nixpkgs.nixlore.dev>
References: <158560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158560/commits/76390b93e573602c8132adc425ced01a40967ec9
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/php/generic.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/interpreters/php/generic.nix b/pkgs/development/interpreters/php/generic.nix
index bf2ff11158ec..644fff6bf958 100644
--- a/pkgs/development/interpreters/php/generic.nix
+++ b/pkgs/development/interpreters/php/generic.nix
@@ -320,6 +320,11 @@ let
             inherit ztsSupport;
           };
 
+          # Temporary build step to debug an issue
+          postBuild = ''
+            make test TESTS='--show-diff tests/blacklist.phpt'
+          '';
+
           meta = with lib; {
             description = "An HTML-embedded scripting language";
             homepage = "https://www.php.net/";
