From: "Pavel Sobolev" <paveloomm@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mobi: remove the version constraint for the `loguru` dependency.
Date: Tue, 26 Sep 2023 12:49:17 +0000
Message-ID: <257444.patch.8e3f0b64abf4@nixpkgs.nixlore.dev>
In-Reply-To: <257444@nixpkgs.nixlore.dev>
References: <257444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257444/commits/8e3f0b64abf425eb0f47722812ac031388ff3d77
X-GitHub-Login: paveloom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mobi/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/mobi/default.nix b/pkgs/development/python-modules/mobi/default.nix
index 262e724a7b53..aec517005af0 100644
--- a/pkgs/development/python-modules/mobi/default.nix
+++ b/pkgs/development/python-modules/mobi/default.nix
@@ -35,6 +35,10 @@ buildPythonPackage rec {
     "mobi"
   ];
 
+  prePatch = ''
+    sed -i 's#loguru = ".*"#loguru = "*"#' pyproject.toml
+  '';
+
   meta = with lib; {
     description = "Library for unpacking unencrypted mobi files";
     homepage = "https://github.com/iscc/mobi";
