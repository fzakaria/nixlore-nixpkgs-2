From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-render-docs manual build failure
Date: Thu, 02 Feb 2023 20:41:28 +0000
Message-ID: <214209.c1414346656@nixpkgs.nixlore.dev>
In-Reply-To: <214209@nixpkgs.nixlore.dev>
References: <214209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214209#issuecomment-1414346656
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like there is no source info in the token: https://github.com/executablebooks/markdown-it-py/issues/219

I wonder if we were able to add it using something like
```patch
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/md.py
@@ -8,6 +8,7 @@ import re
 from .types import RenderFn
 
 import markdown_it
+from markdown_it.rules_core.state_core import StateCore
 from markdown_it.token import Token
 from markdown_it.utils import OptionsDict
 from mdit_py_plugins.container import container_plugin # type: ignore[attr-defined]
@@ -317,6 +318,18 @@ def _block_comment_plugin(md: markdown_it.MarkdownIt) -> None:
     md.block.ruler.after("code", "block_comment", block_comment)
 
 _HEADER_ID_RE = re.compile(r"\s*\{\s*\#([\w-]+)\s*\}\s*$")
+LINE_START_RE = re.compile(r"^")
+
+def line_nos(state: StateCore) -> None:
+    i = 0
+    def repl(match):
+        nonlocal i
+        i = i + 1
+        return f"<!-- line {i} -->"
+
+    string = LINE_START_RE.sub(repl, state.src)
+
+    state.src = string
 
 class Converter(ABC):
     __renderer__: Callable[[Mapping[str, str], markdown_it.MarkdownIt], Renderer]
@@ -333,6 +346,11 @@ class Converter(ABC):
             },
             renderer_cls=lambda parser: self.__renderer__(self._manpage_urls, parser)
         )
+        self._md.core.ruler.before(
+            beforeName='normalize',
+            ruleName='line_nos',
+            fn=line_nos,
+        )
         self._md.use(
             container_plugin,
             name="admonition",
```
