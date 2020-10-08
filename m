From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.sievelib: fix build by adding patch
Date: Thu, 08 Oct 2020 21:38:49 +0000
Message-ID: <100054.patch.4a20f67e0278@nixpkgs.nixlore.dev>
In-Reply-To: <100054@nixpkgs.nixlore.dev>
References: <100054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100054/commits/4a20f67e0278a51dbdc5cde143393c9e1be61cb7
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this fixes installation with newer pip versions

also give a name to an existing patch

(cherry picked from commit 4d111fdf397fc01d88ebfa3374e7977f85195f3c)
---
 pkgs/development/python-modules/sievelib/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/sievelib/default.nix b/pkgs/development/python-modules/sievelib/default.nix
index 8204cc3b4156..7fd955abd17c 100644
--- a/pkgs/development/python-modules/sievelib/default.nix
+++ b/pkgs/development/python-modules/sievelib/default.nix
@@ -12,9 +12,15 @@ buildPythonPackage rec {
 
   patches = [
     (fetchpatch {
+      name = "pip-10-pip-req.patch";
       url = "https://github.com/tonioo/sievelib/commit/1deef0e2bf039a0e817ea6f19aaf1947dc9fafbc.patch";
       sha256 = "0vaj73mcij9dism8vfaai82irh8j1b2n8gf9jl1a19d2l26jrflk";
     })
+    (fetchpatch {
+      name = "requirements-in-setup-py.patch";
+      url = "https://github.com/tonioo/sievelib/commit/91f40ec226ea288e98379da01672a46dabd89fc9.patch";
+      sha256 = "0hph89xn16r353rg6f05bh0cgigmwdc736bya089qc03jhssrgns";
+    })
   ];
 
   buildInputs = [ setuptools_scm ];
