From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyflunearyou: loosen requirements to allow ujson 5.1.0
Date: Sun, 16 Jan 2022 13:23:12 +0000
Message-ID: <155213.patch.7c5198e7c749@nixpkgs.nixlore.dev>
In-Reply-To: <155213@nixpkgs.nixlore.dev>
References: <155213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155213/commits/7c5198e7c749072db001c16ea393fdd971b305ac
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyflunearyou/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pyflunearyou/default.nix b/pkgs/development/python-modules/pyflunearyou/default.nix
index 99506de1026a..8b5b331d24e8 100644
--- a/pkgs/development/python-modules/pyflunearyou/default.nix
+++ b/pkgs/development/python-modules/pyflunearyou/default.nix
@@ -27,6 +27,12 @@ buildPythonPackage rec {
     sha256 = "sha256-Q65OSE4qckpvaIvZULBR434i7hwuVM97eSq1Blb1oIU=";
   };
 
+  # upstream have already made this bump without issue
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace 'ujson = ">=1.35,<5.0"' 'ujson = ">=1.35,<5.2"'
+  '';
+
   nativeBuildInputs = [
     poetry-core
   ];
