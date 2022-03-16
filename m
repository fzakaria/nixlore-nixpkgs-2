From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.60.3 -> 0.61.2
Date: Wed, 16 Mar 2022 08:21:19 +0000
Message-ID: <154833.c1068855085@nixpkgs.nixlore.dev>
In-Reply-To: <154833@nixpkgs.nixlore.dev>
References: <154833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154833#issuecomment-1068855085
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`meld` and `gcr` are also affected:

```
error: builder for '/nix/store/c10z65p2xbbawp2rkf4ckldkxw2vhb27-meld-3.21.1.drv' failed with exit code 1;
       last 10 log lines:
       > Configuring conf.py using configuration
       > Found pkg-config: /nix/store/hmqp1izgl9w66hi498g2yra9blxgkahi-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
       > Program glib-compile-resources found: YES (/nix/store/s9y11yw1m3ymi29phfzgj589dgnqyn1r-glib-2.70.3-dev/bin/glib-compile-resources)
       > Configuring org.gnome.Meld.desktop.in using configuration
       > Program desktop-file-validate found: YES (/nix/store/ihlxnklqbi2c9862z1vq3rr7ay9i5gxx-desktop-file-utils-0.26/bin/desktop-file-validate)
       > Configuring org.gnome.meld.appdata.xml.in using configuration
       >
       > data/meson.build:34:0: ERROR: Function does not take positional arguments.
       >
       > A full log can be found at /build/meld-3.21.1/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/c10z65p2xbbawp2rkf4ckldkxw2vhb27-meld-3.21.1.drv'.
```

```
error: builder for '/nix/store/3zfnzk2xlq1nj62h80rks6m8vc7g4x40-gcr-3.41.0.drv' failed with exit code 1;
       last 10 log lines:
       > Configuring gck-version.h using configuration
       > Program glib-mkenums found: YES (/nix/store/s9y11yw1m3ymi29phfzgj589dgnqyn1r-glib-2.70.3-dev/bin/glib-mkenums)
       > Program glib-mkenums found: YES (/nix/store/s9y11yw1m3ymi29phfzgj589dgnqyn1r-glib-2.70.3-dev/bin/glib-mkenums)
       > Found pkg-config: /nix/store/hmqp1izgl9w66hi498g2yra9blxgkahi-pkg-config-wrapper-0.29.2/bin/pkg-config (0.29.2)
       > Program glib-genmarshal found: YES (/nix/store/s9y11yw1m3ymi29phfzgj589dgnqyn1r-glib-2.70.3-dev/bin/glib-genmarshal)
       > Compiler for C supports link arguments -Wl,--version-script,/build/gcr-3.41.0/gck/libgck.map: YES
       >
       > gck/meson.build:130:2: ERROR: gnome.generate_gir got unknown keyword arguments "packages"
       >
       > A full log can be found at /build/gcr-3.41.0/build/meson-logs/meson-log.txt
       For full logs, run 'nix log /nix/store/3zfnzk2xlq1nj62h80rks6m8vc7g4x40-gcr-3.41.0.drv'.
```
