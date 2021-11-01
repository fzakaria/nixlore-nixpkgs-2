From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mingw cross-compiler is broken when invoked outside of nix
Date: Mon, 01 Nov 2021 15:47:48 +0000
Message-ID: <144126.c956348295@nixpkgs.nixlore.dev>
In-Reply-To: <144126@nixpkgs.nixlore.dev>
References: <144126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144126#issuecomment-956348295
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It appears that the problem is that some bit of state is set by `gcc`'s `setupHook`:
```
$ nix-shell -A pkgsCross.mingwW64.hello
echo 'int main(void) {}' | NIX_DEBUG=0 $CC -x c -
```
appears to work.

This seems quite unfortunate and is IMHO this a sign of an abuse of `setupHook`s as it should always be possible to `nix run` a toolchain's  executables and have something vaguely sensible happen as a result. These paths really should be set by the wrapper if at all possible.
