From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_build-support/cc-wrapper:_pass_in_non-existent_?= =?utf-8?q?--sysroot=3D_to_untangle=E2=80=A6?=
Date: Fri, 27 Jan 2023 19:34:44 +0000
Message-ID: <210004.c1406985704@nixpkgs.nixlore.dev>
In-Reply-To: <210004@nixpkgs.nixlore.dev>
References: <210004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210004#issuecomment-1406985704
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`usbmuxd2` exposed the fact that our `gcc`'s `lib` lacks `libstdc++fs.la`:
```
$ find $(nix-build --no-link -A stdenv.cc.cc.lib) | fgrep libstdc | unnix

/<<NIX>>/gcc-11.3.0-lib/lib/libstdc++fs.la

/<<NIX>>/gcc-11.3.0-lib/lib/libstdc++.la
/<<NIX>>/gcc-11.3.0-lib/lib/libstdc++.so.6.0.29
/<<NIX>>/gcc-11.3.0-lib/lib/libstdc++.so
/<<NIX>>/gcc-11.3.0-lib/lib/libstdc++.so.6
```
Note: `libstdc++fs.la` is alone here.

It was forgotten in non-lib output:
```
$ find $(nix-build --no-link -A stdenv.cc.cc) | fgrep libstdc | unnix
/<<NIX>>/gcc-11.3.0/lib/libstdc++.a
/<<NIX>>/gcc-11.3.0/lib/libstdc++fs.a
```
I'll think of a local `clangStdenv` workaround (or a fix). Only 20 packages seem to use it, might not be too large to rebuild.
