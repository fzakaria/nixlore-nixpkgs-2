From: "Dmitry Bogatov" <serenity@kaction.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3.pkgs.jinja2: make sure python files are installed
Date: Mon, 01 May 2023 00:24:36 +0000
Message-ID: <229204.patch.397c8fe3d358@nixpkgs.nixlore.dev>
In-Reply-To: <229204@nixpkgs.nixlore.dev>
References: <229204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229204/commits/397c8fe3d35822fa39f66d33c52b723d29a089d0
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit fixes both jinja2.out and jinja2.doc

https://github.com/NixOS/nixpkgs/pull/224253: built jinja2.doc, broke jinja2.out
https://github.com/NixOS/nixpkgs/pull/229097: fixed jinja2.out, disabled jinja2.doc
https://github.com/NixOS/nixpkgs/pull/229097#issuecomment-1529158861
---
 .../python-modules/jinja2/default.nix            | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/pkgs/development/python-modules/jinja2/default.nix b/pkgs/development/python-modules/jinja2/default.nix
index 6802811f7b88..bfc418867194 100644
--- a/pkgs/development/python-modules/jinja2/default.nix
+++ b/pkgs/development/python-modules/jinja2/default.nix
@@ -39,6 +39,22 @@ buildPythonPackage rec {
     sphinx-issues
   ];
 
+  # sphinx brings version of jinja2 with "enableDocumentation = false", so pip
+  # deduces it has nothing to do, jinja2 is already installed, so $out ends up
+  # without any python files.
+  #
+  # I can't use --force-uninstall, since then pip will try to uninstall jinja2
+  # coming from sphinx, and will get permission denied. I found no way to hide
+  # that other jinja2 from pip other than manipulate PYTHONPATH.
+  preInstall = lib.optionalString enableDocumentation ''
+    _saved_PYTHONPATH=$PYTHONPATH
+    PYTHONPATH=$(echo $PYTHONPATH | tr ':' '\n'| grep -iv jinja2 | tr '\n' ':')
+  '';
+
+  postInstall = lib.optionalString enableDocumentation ''
+    PYTHONPATH=$_saved_PYTHONPATH
+  '';
+
   # Multiple tests run out of stack space on 32bit systems with python2.
   # See https://github.com/pallets/jinja/issues/1158
   doCheck = !stdenv.is32bit;
