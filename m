From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3.pkgs.ale-py: fix build dependency constraints
Date: Tue, 01 Aug 2023 09:33:16 +0000
Message-ID: <246529.patch.dde7e3b99c18@nixpkgs.nixlore.dev>
In-Reply-To: <246529@nixpkgs.nixlore.dev>
References: <246529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246529/commits/dde7e3b99c185b7b47e7e5472a223ef0f1eeba7a
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ale-py/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ale-py/default.nix b/pkgs/development/python-modules/ale-py/default.nix
index 0b5d9649f476..9fbcad4b4911 100644
--- a/pkgs/development/python-modules/ale-py/default.nix
+++ b/pkgs/development/python-modules/ale-py/default.nix
@@ -7,7 +7,6 @@
 , importlib-metadata
 , importlib-resources
 , lib
-, ninja
 , numpy
 , pybind11
 , pytestCheckHook
@@ -62,9 +61,13 @@ buildPythonPackage rec {
     gym
   ];
 
+  # 1. We don't need the cmake PyPI package.
+  # 2. We build using cmake instead of ninja.
   postPatch = ''
     substituteInPlace pyproject.toml \
-      --replace 'dynamic = ["version"]' 'version = "${version}"'
+      --replace 'dynamic = ["version"]' 'version = "${version}"' \
+      --replace '"cmake~=3.22",' "" \
+      --replace "\"ninja; sys_platform != 'win32' and platform_machine != 'arm64'\"," ""
     substituteInPlace setup.py \
       --replace 'subprocess.check_output(["git", "rev-parse", "--short", "HEAD"], cwd=here)' 'b"${src.rev}"'
   '';
