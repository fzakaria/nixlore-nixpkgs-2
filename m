From: "zseri" <zseri.devel@ytrizja.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.*-nbclassic: fix build failure
Date: Sun, 07 Aug 2022 20:28:37 +0000
Message-ID: <185594.patch.f68ea1838cb1@nixpkgs.nixlore.dev>
In-Reply-To: <185594@nixpkgs.nixlore.dev>
References: <185594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185594/commits/f68ea1838cb1de9337ca572a55716fc12f001ab5
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbclassic/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/nbclassic/default.nix b/pkgs/development/python-modules/nbclassic/default.nix
index fc311125c1d0..7d8513620fca 100644
--- a/pkgs/development/python-modules/nbclassic/default.nix
+++ b/pkgs/development/python-modules/nbclassic/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchFromGitHub
 , python
+, nodejs
 , notebook
 , pythonOlder
 , jupyter_server
@@ -22,6 +23,7 @@ buildPythonPackage rec {
     sha256 = "sha256-5sof5EOqzK7kNHSXp7eJl3ZagZRWF74e08ahqJId2Z8=";
   };
 
+  nativeBuildInputs = [ nodejs ];
   propagatedBuildInputs = [ jupyter_server notebook ];
 
   preCheck = ''
