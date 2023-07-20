From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] notmuch2: fix cross
Date: Thu, 20 Jul 2023 07:35:21 +0000
Message-ID: <244452.patch.5b1f4ec7904b@nixpkgs.nixlore.dev>
In-Reply-To: <244452@nixpkgs.nixlore.dev>
References: <244452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244452/commits/5b1f4ec7904bac0793a74d20f25f6c6ade2bcd18
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit is needed in order to build `pkgsCross.*.notmuch2`
---
 pkgs/development/python-modules/notmuch2/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/notmuch2/default.nix b/pkgs/development/python-modules/notmuch2/default.nix
index 70c422b08b27..96733a140105 100644
--- a/pkgs/development/python-modules/notmuch2/default.nix
+++ b/pkgs/development/python-modules/notmuch2/default.nix
@@ -13,6 +13,7 @@ buildPythonPackage {
 
   sourceRoot = "notmuch-${notmuch.version}/bindings/python-cffi";
 
+  nativeBuildInputs = [ cffi ];
   buildInputs = [ python notmuch cffi ];
 
   # since notmuch 0.35, this package expects _notmuch_config.py that is
