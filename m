From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Applications linked against fontconfig 2.12 do not see fonts on nixos-unstable
Date: Tue, 04 Aug 2020 12:59:31 +0000
Message-ID: <94073.c668581161@nixpkgs.nixlore.dev>
In-Reply-To: <94073@nixpkgs.nixlore.dev>
References: <94073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668581161
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried removing the `domain` argument using
```patch
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -32,7 +32,12 @@ let
   # version is used for configuration folder name, /etc/fonts/VERSION/
   # note: format differs from supportVersion and can not be used with makeCacheConf
   latestVersion  = pkgs.fontconfig.configVersion;
-  latestPkg      = pkgs.fontconfig;
+  latestPkg      = pkgs.fontconfig.overrideAttrs (attrs: {
+    postFixup = (attrs.postFixup or "") + ''
+    # Remove localization domain for backwards compatibility with fontconfig 2.12
+    substituteInPlace $out/etc/fonts/fonts.conf --replace ' domain="fontconfig-conf"' ""
+    '';
+  });
 
   # supported version fonts.conf
   supportFontsConf = pkgs.makeFontsConf { fontconfig = supportPkg; fontDirectories = config.fonts.fonts; };
```
but Kitty built against old fontconfig still does not start:
```python
Fontconfig warning: "/etc/fonts/2.11/fonts.conf", line 5: unknown element "description"
Fontconfig warning: "/etc/fonts/2.11/conf.d/50-user.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/10-hinting-slight.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/10-scale-bitmap-fonts.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/20-unhint-small-vera.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/30-metric-aliases.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/40-nonlatin.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/45-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/45-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/49-sansserif.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/51-local.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/60-generic.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/60-latin.conf", line 4: unknown element "description"
Fontconfig warning: "/nix/store/31sgkzb3x9r20p83xndid2ld64jckg8z-fontconfig-2.13.92/etc/fonts/conf.d/65-nonlatin.conf", line 4: unknown element "description"
[217 14:49:33.975383] Traceback (most recent call last):
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/main.py", line 343, in main
    _main()
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/main.py", line 336, in _main
    run_app(opts, cli_opts, bad_lines)
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/main.py", line 156, in __call__
    set_font_family(opts, debug_font_matching=args.debug_font_fallback)
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/fonts/render.py", line 181, in set_font_family
    font_map = get_font_files(opts)
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/fonts/render.py", line 39, in get_font_files
    return get_font_files_fontconfig(opts)
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/fonts/fontconfig.py", line 123, in get_font_files
    font = find_best_matc/nix/store/8zs8hlgbv9xv4i64pnr5905kq3j9lpm3-fontconfig-2.13.92/etc/fonts/conf.d/49-sansserif.confh(rf, bold, italic)
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/fonts/fontconfig.py", line 93, in find_best_match
    possibility = fc_match(family, False, False, spacing)
  File "/nix/store/51ixfggblf51y0hx59yh0dch30jd7gcg-kitty-0.18.1/bin/../lib/kitty/kitty/fonts/fontconfig.py", line 69, in fc_match
    return fc_match_impl(family, bold, italic, spacing)
KeyError: 'FcFontMatch() failed'
```
Removing the `description`s altogether
```patch
--- a/nixos/modules/config/fonts/fontconfig.nix
+++ b/nixos/modules/config/fonts/fontconfig.nix
@@ -32,7 +32,17 @@ let
   # version is used for configuration folder name, /etc/fonts/VERSION/
   # note: format differs from supportVersion and can not be used with makeCacheConf
   latestVersion  = pkgs.fontconfig.configVersion;
-  latestPkg      = pkgs.fontconfig;
+  latestPkg      = pkgs.fontconfig.overrideAttrs (attrs: {
+    postFixup = (attrs.postFixup or "") + ''
+    # Remove localization domain for backwards compatibility with fontconfig 2.12
+    substituteInPlace $out/etc/fonts/fonts.conf --replace ' domain="fontconfig-conf"' ""
+
+    # Not enough, so let’s try to remove description as well.
+    for f in $(find $out/etc -name '*.conf'); do
+      sed -Ei 's@<description>.+</description>@@g' "$f"
+    done
+    '';
+  });
 
   # supported version fonts.conf
   supportFontsConf = pkgs.makeFontsConf { fontconfig = supportPkg; fontDirectories = config.fonts.fonts; };
```
gets rid of the warnings but the crash still persists.
