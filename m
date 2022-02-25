From: "Malo Bourgon" <mbourgon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ipython: disable failing test on darwin
Date: Fri, 25 Feb 2022 00:20:49 +0000
Message-ID: <161744.patch.d31e0bb8d1d7@nixpkgs.nixlore.dev>
In-Reply-To: <161744@nixpkgs.nixlore.dev>
References: <161744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161744/commits/d31e0bb8d1d7aeab086eeb8efeeabd60c2f3beab
X-GitHub-Login: malob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ipython/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/ipython/default.nix b/pkgs/development/python-modules/ipython/default.nix
index cee9868cfacb..e4ab2d196224 100644
--- a/pkgs/development/python-modules/ipython/default.nix
+++ b/pkgs/development/python-modules/ipython/default.nix
@@ -76,6 +76,11 @@ buildPythonPackage rec {
     testpath
   ];
 
+  # Build environment doesn't have access to macOS `pbcopy` and `pbpaste`.
+  disabledTests = lib.optional stdenv.isDarwin [
+    "test_clipboard_get"
+  ];
+
   meta = with lib; {
     description = "IPython: Productive Interactive Computing";
     homepage = "http://ipython.org/";
