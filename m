From: "zakame" <zakame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: perlPackages.PkgConfig fails to cross-compile
Date: Sat, 04 Sep 2021 15:19:27 +0000
Message-ID: <115170.c912990691@nixpkgs.nixlore.dev>
In-Reply-To: <115170@nixpkgs.nixlore.dev>
References: <115170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115170#issuecomment-912990691
X-GitHub-Login: zakame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As a follow up, the resulting `bin/pkg-config.pl`/`bin/ppkg-config` scripts seem to work:

```
[zakame:~/src/nixpkgs] zakame/perl-PkgConfig-fix-cross-compilation(1) ± ls -l result    
lrwxrwxrwx 1 zakame users 98 Sep  4 23:01 result -> /nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026
[zakame:~/src/nixpkgs] zakame/perl-PkgConfig-fix-cross-compilation(1) ± ls -l result/bin
total 96
-r-xr-xr-x 1 zakame users 48507 Jan  1  1970 pkg-config.pl
-r-xr-xr-x 1 zakame users 48507 Jan  1  1970 ppkg-config
[zakame:~/src/nixpkgs] zakame/perl-PkgConfig-fix-cross-compilation(1) ± head -1 result/bin/pkg-config.pl
#!/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/bin/perl -I/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0 -I/nix/store/a9n06p3xjrdcnnnik46m50a8df49lrwj-perl-5.34.0-aarch64-unknown-linux-gnu/lib/perl5/site_perl/5.34.0/aarch64-linux -I/nix/store/6kx5hrfrm8xrsnvaffyx26r1yvhzj3rz-perl5.34.0-PkgConfig-aarch64-unknown-linux-gnu-0.25026/lib/perl5/site_perl
[zakame:~/src/nixpkgs] zakame/perl-PkgConfig-fix-cross-compilation(1) ± result/bin/pkg-config.pl openssl --libs
-L/usr/lib64 -lssl -lcrypto
[zakame:~/src/nixpkgs] zakame/perl-PkgConfig-fix-cross-compilation(1) 2s ± result/bin/pkg-config.pl gtk --libs    
Can't find gtk.pc in any of /usr/local/lib64/pkgconfig /usr/local/share/pkgconfig /usr/lib64/pkgconfig /usr/share/pkgconfig /usr/local/lib64/pkgconfig /usr/local/share/pkgconfig /usr/lib64/pkgconfig/ /usr/share/pkgconfig/
use the PKG_CONFIG_PATH environment variable, or
specify extra search paths via 'search_paths'
[zakame:~/src/nixpkgs] zakame/perl-PkgConfig-fix-cross-compilation(1) 1 ± result/bin/pkg-config.pl gtk+ --libs
-L/usr/lib64 -lgtk -lgdk -lXext -lX11 -lm -lglib
[zakame:~/src/nixpkgs] zakame/perl-PkgConfig-fix-cross-compilation(1) ± result/bin/pkg-config.pl gtk+ --cflags
-I/usr/include/gtk-1.2 -I/usr/include/glib-1.2 -I/usr/lib64/glib/include
```

(I have multiarch exec via `binfmt_misc` and [qemu-user-static](https://github.com/multiarch/qemu-user-static) enabled BTW)
