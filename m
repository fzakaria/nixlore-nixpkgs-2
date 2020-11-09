From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gnuradio: rewrite
Date: Mon, 09 Nov 2020 12:03:55 +0000
Message-ID: <99685.c723971472@nixpkgs.nixlore.dev>
In-Reply-To: <99685@nixpkgs.nixlore.dev>
References: <99685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99685#issuecomment-723971472
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The source plugins are back now but the wx GUI widgets are gone now. It would be good to have them in the standard build since a lot of flow graphs are still make heavy use of them.

OK. I disabled them by default initially because even versions pre 3.7.14 considered them deprecated, but I guess there's no harm in enabling them.

I do get some warnings though:
```
/nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/4d35k0mp5rc8lz4gzckiml3dg2y9s53x-spidermonkey-60.9.0/lib/libmozjs-60.so)
Failed to load module: /nix/store/a67a2md0lx0krb95zqn4vnnhvn1cfpnc-glib-networking-2.64.3/lib/gio/modules/libgiolibproxy.so
<<< Welcome to GNU Radio Companion 3.7.14.0 >>>

Block paths:
        /nix/store/lr3ar1w1i8jfcpxcak076cjiz8r12ykb-gr-nacl-2017-04-10/share/gnuradio/grc/blocks
        /nix/store/61a4838fczqxprvff6z4fip5vsc0dpdf-gr-gsm-2016-08-25/share/gnuradio/grc/blocks
        /nix/store/x66qx131fbz1jbf17kfxsyk106q0xdsb-gr-ais-2015-12-20/share/gnuradio/grc/blocks
        /nix/store/1zkqsgqziina5b6l8jcdh1cm8rxwd0rq-gr-limesdr-2.0.0/share/gnuradio/grc/blocks
        /nix/store/svarah9hmmkxwpcniz76sbfy6hrndhaq-gr-rds-1.1.0/share/gnuradio/grc/blocks
        /nix/store/q79x702wi2pfwbi8zc4vwdlk8lhfsk5z-gr-osmosdr-0.1.5/share/gnuradio/grc/blocks
        /nix/store/bsbjx6spjz2m2r5hi493iz4af53zz5az-gnuradio-3.7.14.0/share/gnuradio/grc/blocks
/nix/store/hzqxmzgxg03mcm0zl6vps9amcjrh0yaq-python-2.7.18-env/lib/python2.7/site-packages/wx-3.0-gtk2/wx/_core.py:16629: UserWarning: wxPython/wxWidgets release number mismatch
  warnings.warn("wxPython/wxWidgets release number mismatch")
```
And I suspect this is due to the fact that the wx packages are a bit of a mess:

https://github.com/NixOS/nixpkgs/blob/00ecee00bb2fffe675678d3e887310ab07d55c61/pkgs/top-level/python-packages.nix#L7671-L7684

https://github.com/NixOS/nixpkgs/blob/00ecee00bb2fffe675678d3e887310ab07d55c61/pkgs/top-level/all-packages.nix#L16146-L16180

But this is out of scope for this PR.
