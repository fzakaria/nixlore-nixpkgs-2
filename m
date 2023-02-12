From: "pennae" <github@quasiparticle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] nixos-render-docs: use Mapping for options converter
Date: Sun, 12 Feb 2023 12:09:27 +0000
Message-ID: <215973.patch.ad2b150af78f@nixpkgs.nixlore.dev>
In-Reply-To: <215973@nixpkgs.nixlore.dev>
References: <215973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215973/commits/ad2b150af78f260f9b1caee0f4d3d877af78c121
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this way we can pass in frozendicts from other converters.
---
 .../nix/nixos-render-docs/src/nixos_render_docs/options.py      | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
index 95091d3cdd28..b0db410c4818 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
@@ -29,7 +29,7 @@ class BaseConverter(Converter):
 
     _options: dict[str, RenderedOption]
 
-    def __init__(self, manpage_urls: dict[str, str],
+    def __init__(self, manpage_urls: Mapping[str, str],
                  revision: str,
                  markdown_by_default: bool):
         super().__init__(manpage_urls)
