From: "Phillip Cloud" <417981+cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] chore: coverage isn't run during tests so it doesn't need to be in the closure
Date: Mon, 17 Jan 2022 15:33:24 +0000
Message-ID: <155385.patch.94914e3cb74a@nixpkgs.nixlore.dev>
In-Reply-To: <155385@nixpkgs.nixlore.dev>
References: <155385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155385/commits/94914e3cb74ac5ef02c25580288a3f42c414c4e3
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pdm-pep517/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/pdm-pep517/default.nix b/pkgs/development/python-modules/pdm-pep517/default.nix
index 5b4a6f54af53..11d677e11004 100644
--- a/pkgs/development/python-modules/pdm-pep517/default.nix
+++ b/pkgs/development/python-modules/pdm-pep517/default.nix
@@ -4,7 +4,6 @@
 , fetchPypi
 , git
 , pytestCheckHook
-, pytest-cov
 }:
 
 buildPythonPackage rec {
@@ -28,7 +27,6 @@ buildPythonPackage rec {
   checkInputs = [
     pytestCheckHook
     git
-    pytest-cov
   ];
 
   meta = with lib; {
