From: "Ryan Rix" <ryan@whatthefuck.computer>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] watchfiles: substitute version for distinfo
Date: Fri, 24 Jun 2022 23:39:29 +0000
Message-ID: <178901.patch.03376d122051@nixpkgs.nixlore.dev>
In-Reply-To: <178901@nixpkgs.nixlore.dev>
References: <178901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178901/commits/03376d1220518777b536ac0609273b6188180f12
X-GitHub-Login: rrix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream uses github-actions to modify the file while building wheels
for pypi. we blindly set it to ${version} here

https://github.com/samuelcolvin/watchfiles/blob/16b6456fdbf5c838ebcadc23a41dd1346ccf4fc9/.github/workflows/ci.yml#L186-L192
---
 pkgs/development/python-modules/watchfiles/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/watchfiles/default.nix b/pkgs/development/python-modules/watchfiles/default.nix
index 49cbef94b88b..bc7b32a353be 100644
--- a/pkgs/development/python-modules/watchfiles/default.nix
+++ b/pkgs/development/python-modules/watchfiles/default.nix
@@ -60,6 +60,10 @@ buildPythonPackage rec {
     cd tests
   '';
 
+  postUnpack = ''
+    substituteInPlace source/watchfiles/version.py --replace "VERSION = '0.0.dev0'" "VERSION = '${version}'"
+  '';
+
   meta = with lib; {
     broken = stdenv.isDarwin;
     description = "Simple, modern file watching and code reload";
