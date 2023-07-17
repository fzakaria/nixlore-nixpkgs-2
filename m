From: "Yt" <happysalada@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/paddle-bfloat/default.nix
Date: Mon, 17 Jul 2023 03:16:26 +0000
Message-ID: <243898.patch.de2ba762a157@nixpkgs.nixlore.dev>
In-Reply-To: <243898@nixpkgs.nixlore.dev>
References: <243898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243898/commits/de2ba762a1576dd232445b1ad831d64ae0cba4bc
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/paddle-bfloat/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/paddle-bfloat/default.nix b/pkgs/development/python-modules/paddle-bfloat/default.nix
index b579a6a83762..a1d6c591fcf2 100644
--- a/pkgs/development/python-modules/paddle-bfloat/default.nix
+++ b/pkgs/development/python-modules/paddle-bfloat/default.nix
@@ -21,6 +21,9 @@ buildPythonPackage {
 
   postPatch = ''
     sed '1i#include <memory>' -i bfloat16.cc # gcc12
+    # replace deprecated function for python3.11
+    substituteInPlace bfloat16.cc \
+      --replace "Py_TYPE(&NPyBfloat16_Descr) = &PyArrayDescr_Type" "Py_SET_TYPE(&NPyBfloat16_Descr, &PyArrayDescr_Type)"
   '';
 
   disabled = pythonOlder "3.9" || pythonAtLeast "3.12";
