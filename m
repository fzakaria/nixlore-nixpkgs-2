From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] python3Packages.pygls: relax pydantic version constraint
Date: Tue, 04 Jan 2022 03:55:37 +0000
Message-ID: <153432.patch.8796e5217b87@nixpkgs.nixlore.dev>
In-Reply-To: <153432@nixpkgs.nixlore.dev>
References: <153432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153432/commits/8796e5217b878dd40c26602e7117f30d44ac690d
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygls/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/pygls/default.nix b/pkgs/development/python-modules/pygls/default.nix
index 1ce36111ff78..7fabcd6dfd32 100644
--- a/pkgs/development/python-modules/pygls/default.nix
+++ b/pkgs/development/python-modules/pygls/default.nix
@@ -36,6 +36,12 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  postPatch = ''
+    # https://github.com/openlawlibrary/pygls/pull/223
+    substituteInPlace setup.cfg \
+      --replace "pydantic>=1.7,<1.9" "pydantic>=1.7,<1.10"
+  '';
+
   # Fixes hanging tests on Darwin
   __darwinAllowLocalNetworking = true;
 
