From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] nixos-render-docs: refactor option docs restrictions
Date: Sun, 05 Feb 2023 09:03:10 +0000
Message-ID: <214709.patch.fd43bb02f667@nixpkgs.nixlore.dev>
In-Reply-To: <214709@nixpkgs.nixlore.dev>
References: <214709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214709/commits/fd43bb02f6678b81e1a229d7d3716e2403537541
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

move the restrictions we care about into a mixin class. a few more
restrictions will appear soon and a few new converters as well, the
renderers of which need not have these restrictions already baked in by
accident (like the manpage renderer does right now).
---
 .../nix/nixos-render-docs/src/nixos_render_docs/options.py   | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
index 1c0bb77d876f..908c98c8d710 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
@@ -171,7 +171,7 @@ class BaseConverter(Converter):
     @abstractmethod
     def finalize(self) -> str: raise NotImplementedError()
 
-class OptionsDocBookRenderer(DocBookRenderer):
+class OptionDocsRestrictions:
     def heading_open(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                      env: MutableMapping[str, Any]) -> str:
         raise RuntimeError("md token not supported in options doc", token)
@@ -179,6 +179,7 @@ class OptionsDocBookRenderer(DocBookRenderer):
                       env: MutableMapping[str, Any]) -> str:
         raise RuntimeError("md token not supported in options doc", token)
 
+class OptionsDocBookRenderer(OptionDocsRestrictions, DocBookRenderer):
     # TODO keep optionsDocBook diff small. remove soon if rendering is still good.
     def ordered_list_open(self, token: Token, tokens: Sequence[Token], i: int, options: OptionsDict,
                           env: MutableMapping[str, Any]) -> str:
@@ -287,7 +288,7 @@ class DocBookConverter(BaseConverter):
 
         return "\n".join(result)
 
-class OptionsManpageRenderer(ManpageRenderer):
+class OptionsManpageRenderer(OptionDocsRestrictions, ManpageRenderer):
     pass
 
 class ManpageConverter(BaseConverter):
