From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] anytree: disable python2.7 as it requires enum (from python3.4+)
Date: Fri, 11 Sep 2020 11:33:13 +0000
Message-ID: <97761.patch.365a4f8b97a2@nixpkgs.nixlore.dev>
In-Reply-To: <97761@nixpkgs.nixlore.dev>
References: <97761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97761/commits/365a4f8b97a24d279cd65d24da14eac0227d82b9
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/anytree/default.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/python-modules/anytree/default.nix b/pkgs/development/python-modules/anytree/default.nix
index 6b25952493be..cc09a85055ca 100644
--- a/pkgs/development/python-modules/anytree/default.nix
+++ b/pkgs/development/python-modules/anytree/default.nix
@@ -1,5 +1,6 @@
 { lib
 , buildPythonPackage
+, python
 , fetchPypi
 , substituteAll
 , fetchpatch
@@ -26,6 +27,8 @@ buildPythonPackage rec {
     })
   ];
 
+  disabled = python.isPy2;
+
   checkInputs = [
     nose
   ];
