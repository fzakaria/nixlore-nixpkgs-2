From: "hacker1024" <hacker1024@users.sourceforge.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/39] python3.pkgs.gobject-stubs: Disable the check phase
Date: Mon, 28 Aug 2023 10:00:14 +0000
Message-ID: <251939.patch.104326fe1931@nixpkgs.nixlore.dev>
In-Reply-To: <251939@nixpkgs.nixlore.dev>
References: <251939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251939/commits/104326fe19316e58cada4c97d6b0e06783eb0ad6
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pygobject-stubs/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pygobject-stubs/default.nix b/pkgs/development/python-modules/pygobject-stubs/default.nix
index ab34b576e96f4..77ec68ea28842 100644
--- a/pkgs/development/python-modules/pygobject-stubs/default.nix
+++ b/pkgs/development/python-modules/pygobject-stubs/default.nix
@@ -26,6 +26,8 @@ buildPythonPackage rec {
     setuptools
   ];
 
+  # This package does not include any tests.
+  doCheck = false;
 
   meta = with lib; {
     description = "PEP 561 Typing Stubs for PyGObject";
