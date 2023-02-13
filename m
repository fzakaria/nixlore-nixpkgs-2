From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311.pkgs.validobj: disable
Date: Mon, 13 Feb 2023 11:25:48 +0000
Message-ID: <216153.patch.832acbd7434c@nixpkgs.nixlore.dev>
In-Reply-To: <216153@nixpkgs.nixlore.dev>
References: <216153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216153/commits/832acbd7434c69b6c602251240d61b6a754ba17e
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/validobj/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/validobj/default.nix b/pkgs/development/python-modules/validobj/default.nix
index be42bfc0792a..ee3ff3fb3950 100644
--- a/pkgs/development/python-modules/validobj/default.nix
+++ b/pkgs/development/python-modules/validobj/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, pythonAtLeast
 , fetchPypi
 , flit
 , hypothesis
@@ -11,6 +12,9 @@ buildPythonPackage rec {
   version = "0.6";
   format = "pyproject";
 
+  # https://github.com/Zaharid/validobj/issues/8
+  disabled = pythonAtLeast "3.11";
+
   src = fetchPypi {
     inherit pname version;
     sha256 = "sha256-BvnHn0Erk87Ce3tYwYf0tBwRJMrG19Af/Y568VJ02uo=";
