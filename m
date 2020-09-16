From: "galagora" <lightningstrikeiv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages: default to qt514
Date: Wed, 16 Sep 2020 17:28:51 +0000
Message-ID: <98115.patch.4e8ac88594de@nixpkgs.nixlore.dev>
In-Reply-To: <98115@nixpkgs.nixlore.dev>
References: <98115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98115/commits/4e8ac88594de7f0a46841bf1912b972565aea837
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 09d9f1f53a05..c97425702634 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9,8 +9,8 @@
 { pkgs
 , stdenv
 , python
-, qt5
-, libsForQt5
+, qt5 ? pkgs.qt514
+, libsForQt5 ? pkgs.libsForQt514
 , overrides ? (self: super: {})
 }:
 
@@ -21,6 +21,7 @@ let
 
 let
   inherit (python.passthru) isPy27 isPy35 isPy36 isPy37 isPy38 isPy39 isPy3k isPyPy pythonAtLeast pythonOlder;
+  inherit libsForQt5 qt5;
 
   callPackage = pkgs.newScope self;
 
