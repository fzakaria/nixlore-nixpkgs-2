From: "KenMacD" <KenMacD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] meson: 0.57.1 -> 0.60.3, gst-plugins-base 1.18.4 -> 1.18.5
Date: Wed, 10 Nov 2021 15:01:29 +0000
Message-ID: <144779.c965339838@nixpkgs.nixlore.dev>
In-Reply-To: <144779@nixpkgs.nixlore.dev>
References: <144779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144779#issuecomment-965339838
X-GitHub-Login: KenMacD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @cdunster, you probably want to ask this on IRC/Matrix/discourse. In short through Nix lets you have multiple versions of any package in the store, and for development it's not uncommon to want different versions between projects.

I'm using NixOS, so what I typically do for development is create a `shell.nix` per project. In that shell.nix you could specify your version. One example that might work:
```
{ pkgs ? import <nixpkgs> {} }:

with pkgs.lib;

pkgs.mkShell {
  buildInputs = with pkgs; [
    python3
    (meson.overrideAttrs (old: {
      version = "0.59.1";
      src = python3.pkgs.fetchPypi {
        pname = "meson";
        version = "0.59.1";
        sha256 = "0v9m0bazhj48kwc8x3gkxg5c3kcvknvqfjlq22z6pm2h2r2nln6v";
      };
      patches = (take 2 old.patches) ++ [ ./gir-fallback-path.patch ]
        ++ (drop 3 old.patches);
    }))
    # keep this line if you use bash
    pkgs.bashInteractive
  ];
}
```
`git-fallback-path.patch` from the old version doesn't apply, which is why it's replaced. For it I used:
```
--- a/mesonbuild/modules/gnome.py
+++ b/mesonbuild/modules/gnome.py
@@ -913,6 +913,14 @@ class GnomeModule(ExtensionModule):
         if fatal_warnings:
             scan_command.append('--warn-error')
 
+        if len(set([girtarget.get_custom_install_dir()[0] for girtarget in girtargets])) > 1:
+            raise MesonException('generate_gir tries to build multiple libraries with different install_dir at once: {}'.format(','.join([str(girtarget) for girtarget in girtargets])))
+
+        fallback_libpath = girtargets[0].get_custom_install_dir()[0]
+        if fallback_libpath is not None and isinstance(fallback_libpath, str) and len(fallback_libpath) > 0 and fallback_libpath[0] == "/":
+            scan_command += ['--fallback-library-path=' + fallback_libpath]
+
+
         generated_files = [f for f in libsources if isinstance(f, (GeneratedList, CustomTarget, CustomTargetIndex))]
 
         scan_target = self._make_gir_target(state, girfile, scan_command, generated_files, depends, kwargs)
```
Doing something like this would  allow you to use this version just for your code. If you add a package that is built with an older meson (like the other files in the PR) then that package will continue to work as expected.

As for the why, I'm not sure, but I know wlroots couldn't be updated until meson was updated. This led me to [use an overlay](https://github.com/KenMacD/etc-nixos/blob/6e4896e52e464f0469c739fc09d82c7707466e86/hosts/dn/sway-dbg.nix) to be able to do some bug hunting with sway.
