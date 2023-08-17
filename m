From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3.pkgs.gobject-stubs: Disable the check phase
Date: Thu, 17 Aug 2023 02:34:46 +0000
Message-ID: <249663.patch.8b84d90d84c6@nixpkgs.nixlore.dev>
In-Reply-To: <249663@nixpkgs.nixlore.dev>
References: <249663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249663/commits/8b84d90d84c6369dc6625ff620af2fd28b2edcfe
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygobject-stubs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index ab34b576e96f..77ec68ea2884 100644
--- a/pkgs/development/python-modules/pygobject-stubs/default.nix
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  # This package does not include any tests.
+  doCheck = false;
 
   meta = with lib; {
     description = "PEP 561 Typing Stubs for PyGObject";
