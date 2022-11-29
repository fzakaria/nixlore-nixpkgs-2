From: "Philippe Schaaf" <philippe.schaaf@secunet.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] add comment for patch
Date: Tue, 29 Nov 2022 12:49:13 +0000
Message-ID: <203592.patch.fee569558b24@nixpkgs.nixlore.dev>
In-Reply-To: <203592@nixpkgs.nixlore.dev>
References: <203592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203592/commits/fee569558b24d20b99c5c6c72a039f4f717d448b
X-GitHub-Login: snpschaaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Philippe Schaaf <philippe.schaaf@secunet.com>
---
 pkgs/development/python-modules/mkdocs/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/mkdocs/default.nix b/pkgs/development/python-modules/mkdocs/default.nix
index f33551e6ba3b..fd627ca7baab 100644
--- a/pkgs/development/python-modules/mkdocs/default.nix
+++ b/pkgs/development/python-modules/mkdocs/default.nix
@@ -41,6 +41,12 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  # upstream mkdocs could currently not update
+  # it's markdown dependency (breaking changes in minor version update).
+  # see: https://github.com/mkdocs/mkdocs/pull/3052
+  #
+  # Once mkdocs allows the version provided by nixpkgs this patch can be
+  # removed.
   patches = [ ./mkdocs-markdown-bump.patch ];
 
   propagatedBuildInputs = [
