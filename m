From: "sternenseemann" <0rpkxez4ksa01gb3typccl0i@systemli.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/20] nix-template-rpm: remove ocamlExtra
Date: Wed, 26 May 2021 14:48:07 +0000
Message-ID: <124504.patch.6f151fa45ad1@nixpkgs.nixlore.dev>
In-Reply-To: <124504@nixpkgs.nixlore.dev>
References: <124504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124504/commits/6f151fa45ad15d3191efcc86623e90d357c4064d
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This only added createFindlibDestdir which isn't available anymore. A
replacement preInstall hook makes little sense as most packages don't
use the build style that required it anymore. Adjusting the script to
dune packages is not something I'm interested in.

Untested because the script no longer works as `rpm` is not available
for Python 2.7.
---
 pkgs/build-support/templaterpm/nix-template-rpm.py | 11 ++---------
 1 file changed, 2 insertions(+), 9 deletions(-)

diff --git a/pkgs/build-support/templaterpm/nix-template-rpm.py b/pkgs/build-support/templaterpm/nix-template-rpm.py
index db8c0f2064c2..f83017343ce2 100755
--- a/pkgs/build-support/templaterpm/nix-template-rpm.py
+++ b/pkgs/build-support/templaterpm/nix-template-rpm.py
@@ -219,13 +219,6 @@ class SPECTemplate(object):
     out = '  installPhase = \'\'\n    ' + self.rewriteCommands(self.spec.install) + '\n    \'\';\n';
     return out
 
-  @property
-  def ocamlExtra(self):
-    if "ocaml" in self.getBuildInputs("ALL"):
-      return '  createFindlibDestdir = true;\n'
-    else:
-      return ''
-
 
   @property
   def meta(self):
@@ -243,7 +236,7 @@ class SPECTemplate(object):
   def __str__(self):
     head = '{lib, stdenv, fetchurl, ' + ', '.join(self.getBuildInputs("ALL")) + '}:\n\n'
     head += 'stdenv.mkDerivation {\n'
-    body = [ self.name, self.src, self.patch, self.buildInputs, self.configure, self.build, self.ocamlExtra, self.install, self.meta ]
+    body = [ self.name, self.src, self.patch, self.buildInputs, self.configure, self.build, self.install, self.meta ]
     return head + '\n'.join(body)
 
 
@@ -255,7 +248,7 @@ class SPECTemplate(object):
     head += 'stdenv.mkDerivation {\n'
     head += '  inherit (buildRootInput.'+self.rewriteName(self.spec.sourceHeader['name'])+') name version src;\n'
     head += '  patches = buildRootInput.'+self.rewriteName(self.spec.sourceHeader['name'])+'.patches ++ [];\n\n'
-    body = [ self.buildInputs, self.configure, self.build, self.ocamlExtra, self.install, self.meta ]
+    body = [ self.buildInputs, self.configure, self.build, self.install, self.meta ]
     return head + '\n'.join(body)
 
 
