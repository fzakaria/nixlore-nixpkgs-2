From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luarocks-packages-updater: format output with the checkout's treefmt
Date: Sun, 13 Dec 2026 15:55:44 +0000
Message-ID: <601907.patch.e0c114619b0b@nixpkgs.nixlore.dev>
In-Reply-To: <601907@nixpkgs.nixlore.dev>
References: <601907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601907/commits/e0c114619b0b19f714bb7c11573ff1f87f0a5c54
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated file was formatted with whichever nixfmt the updater was
built with, such as the channel's in `nix-shell -p
luarocks-packages-updater`. CI checks it with the treefmt pinned in ci/,
which can carry a different nixfmt and also runs nixf-diagnose, so a
regenerated file could fail the format check.

Build that treefmt from the checkout being updated and format the output
through it, keeping nixfmt for package sets maintained outside Nixpkgs.

nixf-diagnose rejects problems nixfmt accepts, such as undefined
variables, so check each package by rendering and formatting it alone in
the generated file's scope. A bad package then keeps its previous
expression instead of making the whole file unformattable and stopping
the update. Its --auto-fix also repairs some syntax errors instead of
rejecting them, so parse with Nix before formatting.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../lu/luarocks-packages-updater/updater.py   | 124 ++++++++++++------
 1 file changed, 85 insertions(+), 39 deletions(-)

diff --git a/pkgs/by-name/lu/luarocks-packages-updater/updater.py b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
index bdb47f15aec6..52c177e068ee 100755
--- a/pkgs/by-name/lu/luarocks-packages-updater/updater.py
+++ b/pkgs/by-name/lu/luarocks-packages-updater/updater.py
@@ -7,14 +7,13 @@
 # $ nix run nixpkgs#python3Packages.flake8 -- --ignore E501,E265,E402 updater.py
 
 import csv
+import functools
 import inspect
 import logging
 import os
 import re
-import shutil
 import subprocess
 import sys
-import tempfile
 import textwrap
 from dataclasses import dataclass
 from multiprocessing.dummy import Pool
@@ -258,34 +257,14 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
             raise LuaUpdateError(failures)
 
     def generate_nix(self, results: list[tuple[LuaPlugin, str]], outfilename: str):
-        with tempfile.NamedTemporaryFile("w+", suffix=".nix") as f:
-            f.write(HEADER)
-            header2 = textwrap.dedent(
-                """
-            {
-              stdenv,
-              lib,
-              fetchurl,
-              fetchgit,
-              callPackage,
-              ...
-            }:
-            final: prev: {
-            """
-            )
-            f.write(header2)
-            for plugin, nix_expr in results:
-                # Preserved packages also need canonical license metadata.
-                nix_expr = normalize_license_metadata(nix_expr)
-                f.write(f"  {plugin.normalized_name} = {nix_expr}")
-            f.write(FOOTER)
-            f.flush()
-
-            subprocess.run(["nixfmt", f.name], check=True)
-
-            # if everything went fine, move the generated file to its destination
-            # using copy since move doesn't work across disks
-            shutil.copy(f.name, outfilename)
+        assert self.nixpkgs_repo is not None
+        formatter = nix_formatter(Path(self.nixpkgs_repo.working_tree_dir), Path(outfilename))
+        try:
+            formatted = format_nix(render_nix(results), formatter)
+        except subprocess.CalledProcessError as e:
+            log.error("Could not format %s: %s", outfilename, e.stderr)
+            raise
+        Path(outfilename).write_text(formatted)
 
         print(f"updated {outfilename}")
 
@@ -410,8 +389,24 @@ class LuaEditor(nixpkgs_plugin_update.Editor):
                     r = extract_rev(expr)
                     old_versions[name] = f"{v}-{r}" if r else v
 
+            assert self.nixpkgs_repo is not None
+            # Resolve the formatter before the worker threads share it.
+            formatter = nix_formatter(Path(self.nixpkgs_repo.working_tree_dir), Path(output_file))
+
+            def generate(plug: LuaPlugin) -> tuple[LuaPlugin, str | None, str | None]:
+                plug, nix_expr, error = generate_pkg_nix(plug)
+                if nix_expr is None:
+                    return plug, None, error
+                # Check each package alone so one bad expression fails only its own update.
+                try:
+                    format_nix(render_nix([(plug, nix_expr)]), formatter)
+                except subprocess.CalledProcessError as e:
+                    log.error("Invalid nix expression for %s: %s", plug.name, e)
+                    return plug, None, e.stderr or str(e)
+                return plug, nix_expr, None
+
             with Pool(processes=config.proc) as pool:
-                results = pool.map(generate_pkg_nix, specs_to_process)
+                results = pool.map(generate, specs_to_process)
 
             results_map = {}
             for plug, nix_expr, error in results:
@@ -497,6 +492,65 @@ def run_luarocks(cmd: list[str]) -> str:
     return subprocess.check_output(cmd, text=True)
 
 
+@functools.cache
+def nixpkgs_treefmt(root: Path) -> str:
+    """Build the treefmt that Nixpkgs CI checks formatting with."""
+    out = subprocess.run(
+        ["nix-build", "--no-out-link", str(root / "ci"), "-A", "fmt.pkg"],
+        check=True,
+        stdout=subprocess.PIPE,
+        text=True,
+    ).stdout.strip()
+    return os.path.join(out, "bin", "treefmt")
+
+
+def nix_formatter(root: Path, outfile: Path) -> list[str]:
+    """Return the command that formats outfile from stdin."""
+    root = root.resolve()
+    outfile = outfile.resolve()
+    if (root / "ci" / "treefmt.nix").exists() and outfile.is_relative_to(root):
+        return [nixpkgs_treefmt(root), "--tree-root", str(root), "--stdin", str(outfile)]
+    # Out-of-tree package sets have no Nixpkgs CI formatting to follow.
+    return ["nixfmt", "-"]
+
+
+def render_nix(results: list[tuple[LuaPlugin, str]]) -> str:
+    header2 = textwrap.dedent(
+        """
+    {
+      stdenv,
+      lib,
+      fetchurl,
+      fetchgit,
+      callPackage,
+      ...
+    }:
+    final: prev: {
+    """
+    )
+    parts = [HEADER, header2]
+    for plugin, nix_expr in results:
+        # Preserved packages also need canonical license metadata.
+        nix_expr = normalize_license_metadata(nix_expr)
+        parts.append(f"  {plugin.normalized_name} = {nix_expr}")
+    parts.append(FOOTER)
+    return "".join(parts)
+
+
+def format_nix(content: str, formatter: list[str]) -> str:
+    # Nixpkgs' treefmt runs nixf-diagnose --auto-fix, which repairs some syntax
+    # errors instead of rejecting them.
+    subprocess.run(
+        ["nix-instantiate", "--parse", "-"],
+        input=content,
+        text=True,
+        stdout=subprocess.DEVNULL,
+        stderr=subprocess.PIPE,
+        check=True,
+    )
+    return subprocess.run(formatter, input=content, text=True, capture_output=True, check=True).stdout
+
+
 def generate_pkg_nix(plug: LuaPlugin):
     """
     Generate nix expression for a luarocks package
@@ -534,14 +588,6 @@ def generate_pkg_nix(plug: LuaPlugin):
                 cmd.append(f"--lua-dir={lua_dir}")
 
         output = run_luarocks(cmd)
-        subprocess.run(
-            ["nixfmt", "-"],
-            input=output,
-            text=True,
-            stdout=subprocess.DEVNULL,
-            stderr=subprocess.PIPE,
-            check=True,
-        )
         ## FIXME: luarocks nix command output isn't formatted properly
         output = normalize_license_metadata(output)
         output = "callPackage(\n" + output.strip() + ") {};\n\n"
