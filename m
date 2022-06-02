From: "Julian Stecklina" <julian.stecklina@cyberus-technology.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] lexicon: read version from pyproject.toml
Date: Thu, 02 Jun 2022 13:33:54 +0000
Message-ID: <175939.patch.9a29237a78d0@nixpkgs.nixlore.dev>
In-Reply-To: <175939@nixpkgs.nixlore.dev>
References: <175939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175939/commits/9a29237a78d01d77ece14e1e940c60850c61ac6d
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/lexicon/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/admin/lexicon/default.nix b/pkgs/tools/admin/lexicon/default.nix
index 0bbcfb495879..9a082be56b6e 100644
--- a/pkgs/tools/admin/lexicon/default.nix
+++ b/pkgs/tools/admin/lexicon/default.nix
@@ -6,7 +6,10 @@
 , poetrylock ? ./poetry.lock
 }:
 
-poetry2nix.mkPoetryApplication {
+let
+  pyprojectToml = lib.importTOML pyproject;
+  pyprojectVersion = pyprojectToml.tool.poetry.version;
+in poetry2nix.mkPoetryApplication {
 
   inherit pyproject poetrylock;
 
@@ -15,7 +18,7 @@ poetry2nix.mkPoetryApplication {
   projectDir = fetchFromGitHub {
     owner = "AnalogJ";
     repo = "lexicon";
-    rev = "v3.11.2";
+    rev = "v${pyprojectVersion}";
     hash = "sha256-z0GaA1O0ctP280QvhdzW7Cxonidz9dOnP6N4RJ+tqfw=";
   };
 
