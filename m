From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] testing ofborg if ofborg rebuilds this
Date: Mon, 28 Mar 2022 03:20:17 +0000
Message-ID: <166029.patch.cd4e2fc63d77@nixpkgs.nixlore.dev>
In-Reply-To: <166029@nixpkgs.nixlore.dev>
References: <166029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166029/commits/cd4e2fc63d77eb36a3b5e63dd546a75a1180b54f
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xpybutil/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/xpybutil/default.nix b/pkgs/development/python-modules/xpybutil/default.nix
index cc574c582418..6e11a44d738e 100644
--- a/pkgs/development/python-modules/xpybutil/default.nix
+++ b/pkgs/development/python-modules/xpybutil/default.nix
@@ -12,6 +12,8 @@ buildPythonPackage rec {
     sha256 = "17gbqq955fcl29aayn8l0x14azc60cxgkvdxblz9q8x3l50w0xpg";
   };
 
+  postPatch = ''true'';
+
   # pillow is a dependency in image.py which is not listed in setup.py
   propagatedBuildInputs = [ pillow xcffib ];
 
