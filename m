From: "yl3dy" <yl3dy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Trying to make use of `lib.systems.architectures.features`
Date: Mon, 03 Jul 2023 20:16:42 +0000
Message-ID: <240045.c1619103225@nixpkgs.nixlore.dev>
In-Reply-To: <240045@nixpkgs.nixlore.dev>
References: <240045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240045#issuecomment-1619103225
X-GitHub-Login: yl3dy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have to set `system-features` for Nix for `localSystem` to work correctly, the error message says exactly that. E.g. in `configuration.nix`:

```nix
nix.extraOptions = ''
  system-features = system-features = nixos-test benchmark big-parallel kvm gccarch-znver2
'';
```

However, it's not guaranteed that an actual `-march=znver2` will be used, `stdenv.hostSystem.*` functions have to be explicitly used in a derivation. An alternative might be to wrap stdenv with `wrapCFlags` and specify desired ones. See also [wiki](https://nixos.wiki/wiki/Build_flags).

But next time please use https://discourse.nixos.org for support questions.
