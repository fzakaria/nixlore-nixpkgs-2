From: "Ivar Scholten" <ivar.scholten@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.twilio: unbreak
Date: Sun, 09 May 2021 14:04:00 +0000
Message-ID: <122349.patch.ca6c026bbad5@nixpkgs.nixlore.dev>
In-Reply-To: <122349@nixpkgs.nixlore.dev>
References: <122349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122349/commits/ca6c026bbad58be28aca4125ee37264d378bfd82
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twilio/default.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/development/python-modules/twilio/default.nix b/pkgs/development/python-modules/twilio/default.nix
index 367117e17e83..ca6b0693129c 100644
--- a/pkgs/development/python-modules/twilio/default.nix
+++ b/pkgs/development/python-modules/twilio/default.nix
@@ -22,6 +22,15 @@ buildPythonPackage rec {
     sha256 = "sha256-vVJuuPxVyOqnplPYrjCjIm5IyIFZvsCMoDLrrHpHK+4=";
   };
 
+  # Remove overly strict version contraints
+  prePatch = ''
+    substituteInPlace setup.py --replace \
+      "PyJWT == 1.7.1" "PyJWT"
+
+    # Remove unit tests that depend on an outdated version of PyJWT
+    rm -r tests/unit/jwt
+  '';
+
   propagatedBuildInputs = [
     pyjwt
     pysocks
