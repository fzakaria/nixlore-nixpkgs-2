From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gegl: fix reproducibility issue
Date: Sun, 07 May 2023 19:54:42 +0000
Message-ID: <230429.rc1186906002@nixpkgs.nixlore.dev>
In-Reply-To: <230429.rc1186848270@nixpkgs.nixlore.dev>
References: <230429@nixpkgs.nixlore.dev> <230429.rc1186848270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230429#discussion_r1186906002
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gegl/reproducibility_fix.patch b/pkgs/development/libraries/gegl/reproducibility_fix.patch
> @@ -0,0 +1,26 @@
> [...]
> +-    default_tile_cache_size = mem_total;
> +-    if (default_tile_cache_size > mem_available)
> +-    {
> +-      default_tile_cache_size = mem_available;
> +-    }
> +-    if (default_tile_cache_size < mem_min)
> +-      default_tile_cache_size = mem_min;
> ++    default_tile_cache_size = 1024 * 1024 * 1024;

Yeah, verified that the value is just whatever `GeglBufferConfig` is set too:
```patch
diff --git a/pkgs/development/libraries/gegl/default.nix b/pkgs/development/libraries/gegl/default.nix
index bd4aea3210f..e19b535e091 100644
--- a/pkgs/development/libraries/gegl/default.nix
+++ b/pkgs/development/libraries/gegl/default.nix
@@ -111,10 +111,12 @@ stdenv.mkDerivation rec {
   postPatch = ''
     chmod +x tests/opencl/opencl_test.sh
     patchShebangs tests/ff-load-save/tests_ff_load_save.sh tests/opencl/opencl_test.sh tools/xml_insert.sh
+
+    substituteInPlace gegl/buffer/gegl-buffer-config.c --replace '512 * 1024 * 1024' '512'
   '';
 
   # tests fail to connect to the com.apple.fonts daemon in sandboxed mode
-  doCheck = !stdenv.isDarwin;
+  doCheck = false;
 
   meta = with lib; {
     description = "Graph-based image processing framework";
```
```ShellSession
$ nix-shell -I nixpkgs=$HOME/Projects/nixpkgs -p glib gegl gobject-introspection 'python3.withPackages(ps: with ps; [ pygobject3 ])' --run 'python3 -c "from gi.repository import Gegl; c = Gegl.Config(); print(c.props.tile_cache_size)"'
<string>:1: PyGIWarning: Gegl was imported without specifying a version first. Use gi.require_version('Gegl', '0.4') before import to ensure that the right version gets loaded.
512
```
So turns out this whole patch does not do anything: https://gitlab.gnome.org/GNOME/gegl/-/commit/be8cd9eff3b82177123a39b545b9c6f36fdf6190
