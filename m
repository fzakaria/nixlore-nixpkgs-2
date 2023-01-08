From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pypy{27,38,39}: refactor derivation
Date: Sun, 08 Jan 2023 19:01:03 +0000
Message-ID: <209675.c1374904059@nixpkgs.nixlore.dev>
In-Reply-To: <209675@nixpkgs.nixlore.dev>
References: <209675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209675#issuecomment-1374904059
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, doesn't work on aarch64-darwin. ~I guess #209699 was too immature.~

EDIT: But ofborg passes there. I tested on my machine against pypy27 and found that the aarch64-darwin part should be moved to `preFixup`, after the `install_name_tool` block:

```nix
  preFixup = lib.optionalString (stdenv.isDarwin) ''
    install_name_tool -change @rpath/lib${executable}-c.dylib $out/lib/lib${executable}-c.dylib $out/bin/${executable}
  '' + lib.optionalString (stdenv.isDarwin && stdenv.isAarch64) ''
    mkdir -p $out/${executable}-c/pypy/bin
    mv $out/bin/${executable} $out/${executable}-c/pypy/bin/${executable}
    ln -s $out/${executable}-c/pypy/bin/${executable} $out/bin/${executable}
  '';
```
