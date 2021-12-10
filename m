From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pango: 1.48.10 -> 1.50.0
Date: Fri, 10 Dec 2021 11:04:22 +0000
Message-ID: <149629.c990874483@nixpkgs.nixlore.dev>
In-Reply-To: <149629@nixpkgs.nixlore.dev>
References: <149629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149629#issuecomment-990874483
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pangomm-2.46.1` fails the build in `staging` as:

```
$ nix build -f. pangomm -L
...
pangomm> FAILED: pango/pangomm/libpangomm-1.4.so.1.0.30.p/.._.._untracked_pango_pangomm_attrlist.cc.o
pangomm> g++ -Ipango/pangomm/libpangomm-1.4.so.1.0.30.p -Ipango -I../pango -I../untracked/pango -I/nix/store/njmqy1fbc0b56iab8yvjm6myfs0f1zcc-glib-2.70.2-dev/include -I/nix/store/njmqy1fbc0b56iab8yvjm6myfs0f1zcc-glib-2.70.2-dev/include/glib-2.0 -I/nix/store/h3pvhilvbgny4fbjxs1vn4mzqzr5c1j1-glib-2.70.2/lib/glib-2.0/include -I/nix/store/7x4xzxm4hwjdnv2maqpw3jn2xf7dn9hd-glibmm-2.66.2-dev/include/glibmm-2.4 -I/nix/store/ikhp69irakn67p7fppk9birhkpid5vzn-glibmm-2.66.2/lib/glibmm-2.4/include -I/nix/store/mpilkb26m3m5lwpfa10262p35av5phj9-libsigc++-2.10.7/include/sigc++-2.0 -I/nix/store/mpilkb26m3m5lwpfa10262p35av5phj9-libsigc++-2.10.7/lib/sigc++-2.0/include -I/nix/store/4zmbpwmpvf2a0vyzsc1gbmdwp1vz3w85-cairo-1.16.0-dev/include/cairo -I/nix/store/kspi0g4xv0dx265jic5kl8b1jv9w96h7-freetype-2.11.0-dev/include/freetype2 -I/nix/store/kspi0g4xv0dx265jic5kl8b1jv9w96h7-freetype-2.11.0-dev/include -I/nix/store/17vgyl3hp76q023f3lxdcq7znwjjy0nb-cairomm-1.14.3-dev/include/cairomm-1.0 -I/nix/store/rh0s7xgzw66l47pfh231wv7msaz9j7mz-cairomm-1.14.3/lib/cairomm-1.0/include -I/nix/store/plh59yij2bbckk48y15jh7cfshwcl855-pango-1.50.0-dev/include/pango-1.0 -I/nix/store/6rn5f7ynn5wlvwkgq26jcmfi5hki41b8-harfbuzz-3.1.2-dev/include/harfbuzz -fdiagnostics-color=always -pipe -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wnon-virtual-dtor -std=c++11 -Wall -fPIC -DPANGOMM_BUILD=1 -MD -MQ pango/pangomm/libpangomm-1.4.so.1.0.30.p/.._.._untracked_pango_pangomm_attrlist.cc.o -MF pango/pangomm/libpangomm-1.4.so.1.0.30.p/.._.._untracked_pango_pangomm_attrlist.cc.o.d -o pango/pangomm/libpangomm-1.4.so.1.0.30.p/.._.._untracked_pango_pangomm_attrlist.cc.o -c ../untracked/pango/pangomm/attrlist.cc
pangomm> ../untracked/pango/pangomm/attrlist.cc: In constructor 'Pango::AttrList::AttrList(const Glib::ustring&, gunichar)':
pangomm> ../untracked/pango/pangomm/attrlist.cc:38:20: error: 'pango_parse_markup' was not declared in this scope
pangomm>    38 |   gboolean bTest = pango_parse_markup(markup_text.c_str(), -1 /* means null-terminated */, accel_marker,
pangomm>       |                    ^~~~~~~~~~~~~~~~~~
pangomm> ../untracked/pango/pangomm/attrlist.cc: In constructor 'Pango::AttrList::AttrList(const Glib::ustring&, gunichar, Glib::ustring&, gunichar&)':
pangomm> ../untracked/pango/pangomm/attrlist.cc:65:20: error: 'pango_parse_markup' was not declared in this scope
pangomm>    65 |   gboolean bTest = pango_parse_markup(markup_text.c_str(), -1 /* means null-terminated */, accel_marker,
pangomm>       |                    ^~~~~~~~~~~~~~~~~~
pangomm> ninja: build stopped: subcommand failed.
```

Bisect points at b8276258cb59309b18b99bd59427e35bcd58ffd3 `pango: 1.48.10 -> 1.50.0`.
