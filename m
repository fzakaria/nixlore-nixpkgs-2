From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos-render-docs: handle `dirtyRev` revisions
Date: Tue, 11 Jul 2023 00:09:54 +0000
Message-ID: <242732.patch.ab31be9819b7@nixpkgs.nixlore.dev>
In-Reply-To: <242732@nixpkgs.nixlore.dev>
References: <242732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242732/commits/ab31be9819b720c4cb6168a60647b0197603c7d4
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nixos-render-docs/src/nixos_render_docs/options.py    | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
index 2813ffcf8bc0..badc0c5f1843 100644
--- a/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
+++ b/pkgs/tools/nix/nixos-render-docs/src/nixos_render_docs/options.py
@@ -59,9 +59,11 @@ class BaseConverter(Converter[md.TR], Generic[md.TR]):
                 if self._revision == 'local':
                     href = f"https://github.com/NixOS/nixpkgs/blob/master/{loc}"
                 else:
-                    href = f"https://github.com/NixOS/nixpkgs/blob/{self._revision}/{loc}"
+                    revision = self._revision.removesuffix("-dirty")
+                    href = f"https://github.com/NixOS/nixpkgs/blob/{revision}/{loc}"
             else:
                 href = f"file://{loc}"
+
             # Print the filename and make it user-friendly by replacing the
             # /nix/store/<hash> prefix by the default location of nixos
             # sources.
@@ -71,6 +73,10 @@ class BaseConverter(Converter[md.TR], Generic[md.TR]):
                 name = f"<nixops/{loc[loc.find('/nix/') + 5:]}>"
             else:
                 name = loc
+
+            if self._revision.endswith("-dirty"):
+                name += " (modified)"
+
             return (href, name)
         else:
             return (loc['url'] if 'url' in loc else None, loc['name'])
