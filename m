From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python39Packages.sphinx: fix reproducibility
Date: Thu, 12 May 2022 00:48:15 +0000
Message-ID: <172642.patch.d19140a8ce81@nixpkgs.nixlore.dev>
In-Reply-To: <172642@nixpkgs.nixlore.dev>
References: <172642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172642/commits/d19140a8ce816c2c6bce36d17877ce5d1e0d16ba
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx/default.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/python-modules/sphinx/default.nix b/pkgs/development/python-modules/sphinx/default.nix
index bae27c6133e2..1895db76655c 100644
--- a/pkgs/development/python-modules/sphinx/default.nix
+++ b/pkgs/development/python-modules/sphinx/default.nix
@@ -51,6 +51,13 @@ buildPythonPackage rec {
   postPatch = ''
     substituteInPlace setup.py \
       --replace "docutils>=0.14,<0.18" "docutils>=0.14"
+
+    # https://github.com/sphinx-doc/sphinx/blob/master/setup.cfg#L4-L6
+    # we use a version tag
+    # impurity
+    substituteInPlace setup.cfg \
+      --replace "tag_build = .dev" "" \
+      --replace "tag_date = true" ""
   '';
 
   propagatedBuildInputs = [
