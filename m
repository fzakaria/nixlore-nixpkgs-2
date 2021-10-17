From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: A headless librsvg so servers/clis don't depend on NixOS environment.noXlibs
Date: Sun, 17 Oct 2021 12:12:47 +0000
Message-ID: <126611.c945104647@nixpkgs.nixlore.dev>
In-Reply-To: <126611@nixpkgs.nixlore.dev>
References: <126611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126611#issuecomment-945104647
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sphinx has stopped depending on librsvg, cairo, etc, so it's solved for ghc and a bunch of python packages. However, it is still relevant for imagemagick, which is used in server applications including mastodon, mediawiki, nextcloud, discourse, pict-rs, and a number of command line tools.

```
$ nix-build --expr 'with import ./. {}; testEqualDerivation "ghc does not have to be rebuilt when environment.noXlibs is set." imagemagick (nixos { environment.noXlibs = true;})._module.args.pkgs.imagemagick'
this derivation will be built:
  /nix/store/yzrmwzab7grbp2hj50x8b89n4yn71611-testEqualDerivation-imagemagick-7.1.0-9.drv
building '/nix/store/yzrmwzab7grbp2hj50x8b89n4yn71611-testEqualDerivation-imagemagick-7.1.0-9.drv'...
ghc does not have to be rebuilt when environment.noXlibs is set.
However, the derivations differ:

nix-diff /nix/store/7qwryd2a4df7jp3ms3a7c6pacikljaw1-imagemagick-7.1.0-9.drv /nix/store/9wnwhyf9v6z1sfnw2f8k59sr25xl6rzi-imagemagick-7.1.0-9.drv
- /nix/store/7qwryd2a4df7jp3ms3a7c6pacikljaw1-imagemagick-7.1.0-9.drv:{out}
+ /nix/store/9wnwhyf9v6z1sfnw2f8k59sr25xl6rzi-imagemagick-7.1.0-9.drv:{out}
• The input derivation named `djvulibre-3.5.28` differs
  - /nix/store/if9cfmch7n5x2zh2d4w6pdr297xl0bi6-djvulibre-3.5.28.drv:{dev}
  + /nix/store/p92zl7mzaj0k9nb9dk8jam40av1748r3-djvulibre-3.5.28.drv:{dev}
  • The input derivation named `librsvg-2.52.0` differs
    - /nix/store/hr18mwsyw99036wwbvd7pq60l65ap0na-librsvg-2.52.0.drv:{dev}
    + /nix/store/7hx6cl51fibhxa4yczd1j0p4d3ksfzq9-librsvg-2.52.0.drv:{dev}
    • The input derivation named `cairo-1.16.0` differs
      - /nix/store/nrfrmy51ig62gc40hrr4g3p1pzry2r9h-cairo-1.16.0.drv:{dev}
      + /nix/store/yqghwjnb4zi7fidjsdirv6y9cpn53sv3-cairo-1.16.0.drv:{dev}
      • The set of input derivation names do not match:
          - libGL-1.3.4
          - libXext-1.3.4
          - libXrender-0.9.10
          - libxcb-1.14
          - xcb-util-0.4.0
      • The environments do not match:
          configureFlags=''
          --enable-tee --enable-xcb --enable-gl --enable-pdf --disable-xlib
      ''
          propagatedBuildInputs=''
          /nix/store/p9g0xvbzjwb19mxm5hlsq7masa1m0c4y-fontconfig-2.13.94-dev /nix/store/29q5c962wxsm01hjd7sp7128pdh6whdz-expat-2.4.1-dev /nix/store/5cnxrj3ri3gz35bp6blg586jq35c8p69-freetype-2.11.0-dev /nix/store/j8s8h5h2xyjdcsxv3h8yzwngabfw6sbd-pixman-0.38.4 /nix/store/zzvn0d7p8nc3yq2n5y1i2sx4wpphf87l-zlib-1.2.11-dev /nix/store/d1x048wcw4a3jaanbrzvhx4z3xswg949-libpng-apng-1.6.37-dev /nix/store/hi151bqjgh9ckwyjhdq0xlxk1bryxqzi-libXext-1.3.4-dev /nix/store/bk0kxdm2pcpppi3vykqi7p9g2z7gsr3h-libXrender-0.9.10-dev /nix/store/yqvbnvl33vrif1l7rafgniaidylqyjy7-libxcb-1.14-dev /nix/store/5v368gynyyzl2js1rn1nch30rmvhidxy-xcb-util-0.4.0-dev /nix/store/rrmzjd6gybl8ynnlnclxmla9rvcpw0cc-glib-2.70.0-dev /nix/store/j1dn71biz3xfjkvjabk04fi1wpb11b7j-libGL-1.3.4-dev
      ''
    • The input derivation named `gdk-pixbuf-2.42.6` differs
      - /nix/store/dk6pgpr798zlx6gfl2hmayprpwdjwzw4-gdk-pixbuf-2.42.6.drv:{dev,out}
      + /nix/store/66ixm7n2gibc4lpmyldyv2a0wasgfmi6-gdk-pixbuf-2.42.6.drv:{dev,out}
      • The input derivation named `gobject-introspection-1.70.0` differs
        - /nix/store/hhnx1dxbw5d86c3n7xbjqxxwp91p6llp-gobject-introspection-1.70.0.drv:{dev}
        + /nix/store/h7d73c4sm2fshbdhk6xa0jj0mkvxvl81-gobject-introspection-1.70.0.drv:{dev}
        • The set of input derivation names do not match:
            - absolute_gir_path.patch
        • The environments do not match:
            patches=''
            /nix/store/2f1gkwv3mnnhc7hfdc4hipynvfcrsfay-absolute_shlib_path.patch /nix/store/sbam45adgdkgmxyka98lm3lppfs5gd6g-absolute_gir_path.patch
        ''
      • Skipping environment comparison
    • The input derivation named `gobject-introspection-1.70.0` differs
      • These two derivations have already been compared
    • The input derivation named `pango-1.48.10` differs
      - /nix/store/k2zwj8592iqrilpak2d3hrkmk7xnhvg4-pango-1.48.10.drv:{dev}
      + /nix/store/9k9aw4n7cnlsbhjqi6a2sz8vrf4dhq77-pango-1.48.10.drv:{dev}
      • The input derivation named `cairo-1.16.0` differs
        • These two derivations have already been compared
      • The input derivation named `gobject-introspection-1.70.0` differs
        • These two derivations have already been compared
      • The input derivation named `harfbuzz-2.8.2` differs
        - /nix/store/0m176yrfspzk6r3wk121p9nn6h6daraj-harfbuzz-2.8.2.drv:{dev}
        + /nix/store/kypx6wpnwhra9ys44x7ly3zgxrpqwwx5-harfbuzz-2.8.2.drv:{dev}
        • The input derivation named `gobject-introspection-1.70.0` differs
          • These two derivations have already been compared
        • Skipping environment comparison
      • Skipping environment comparison
    • Skipping environment comparison
  • Skipping environment comparison
• The input derivation named `libjxl-0.5` differs
  - /nix/store/ag8j2y9w3w2761h6nniwaf0wp80zkd4v-libjxl-0.5.drv:{out}
  + /nix/store/05w0qwi6ix4x8jnya4qnhrxkz03ybg3s-libjxl-0.5.drv:{out}
  • The input derivation named `graphviz-2.47.3` differs
    - /nix/store/mind962irh3ymaia4ma0lmcz25l765kr-graphviz-2.47.3.drv:{out}
    + /nix/store/0xksvds7xkcjjw69mlfbyn09d4zpfslh-graphviz-2.47.3.drv:{out}
    • The input derivation named `pango-1.48.10` differs
      • These two derivations have already been compared
    • Skipping environment comparison
  • Skipping environment comparison
• The input derivation named `librsvg-2.52.0` differs
  • These two derivations have already been compared
• Skipping environment comparison
error: builder for '/nix/store/yzrmwzab7grbp2hj50x8b89n4yn71611-testEqualDerivation-imagemagick-7.1.0-9.drv' failed with exit code 1;
       last 10 log lines:
       >   • The input derivation named `graphviz-2.47.3` differs
       >     - /nix/store/mind962irh3ymaia4ma0lmcz25l765kr-graphviz-2.47.3.drv:{out}
       >     + /nix/store/0xksvds7xkcjjw69mlfbyn09d4zpfslh-graphviz-2.47.3.drv:{out}
       >     • The input derivation named `pango-1.48.10` differs
       >       • These two derivations have already been compared
       >     • Skipping environment comparison
       >   • Skipping environment comparison
       > • The input derivation named `librsvg-2.52.0` differs
       >   • These two derivations have already been compared
       > • Skipping environment comparison
       For full logs, run 'nix log /nix/store/yzrmwzab7grbp2hj50x8b89n4yn71611-testEqualDerivation-imagemagick-7.1.0-9.drv'.


```
