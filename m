From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/26] python3Packages.pycmarkgfm: fix cross-compilation
Date: Wed, 20 Oct 2021 05:31:03 +0000
Message-ID: <142301.patch.4015846f609f@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301/commits/4015846f609f7438cf475f1bf251ebc23f55db48
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pycmarkgfm/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pycmarkgfm/default.nix b/pkgs/development/python-modules/pycmarkgfm/default.nix
index 36b171c22b12..348bca8d49e7 100644
--- a/pkgs/development/python-modules/pycmarkgfm/default.nix
+++ b/pkgs/development/python-modules/pycmarkgfm/default.nix
@@ -10,6 +10,8 @@ buildPythonPackage rec {
     sha256 = "694cb242f4961437c30b5b015dfbce9d1a1fa48305c2e39f902ce7c65b4cbe0e";
   };
 
+  propagatedNativeBuildInputs = [ cffi ];
+
   propagatedBuildInputs = [ cffi ];
 
   # I would gladly use pytestCheckHook, but pycmarkgfm relies on a native
