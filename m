From: "lelgenio" <lelgenio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release 23.05] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Wed, 09 Aug 2023 16:43:36 +0000
Message-ID: <247270.c1671780067@nixpkgs.nixlore.dev>
In-Reply-To: <247270@nixpkgs.nixlore.dev>
References: <247270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247270#issuecomment-1671780067
X-GitHub-Login: lelgenio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy

> greetings !

G'day!

>  i am not sure this meets back porting criteria ( although I can be wrong )
> change `sha256` `cargoSha256` will result in merge conflicts for future backports

Agreed, maybe backporting the entirety of https://github.com/NixOS/nixpkgs/pull/232070 would be preferable?

>  it looks like the change is intented for external consumer ( outside of `<nixpkgs>`) in which case it's not necessary as you can do `overrideAttrs old: { src =   }`

I'm well aware, the intention here was to improve the ergonomics of overriding the version, something which is basically mandatory for `wasm-bindgen-cli`. The harsh version requirements of WBGC make overrides the rule, not the exception. In nixpkgs WBGC is only used by lldap, which needs an override.

Almost **every** user of `wasm-bindgen-cli` would need to interact with this code:
```nix
pkgs.wasm-bindgen-cli.override {
  version = "0.2.84";
  hash = "sha256-0rK+Yx4/Jy44Fw5VwJ3tG243ZsyOIBBehYU54XP/JGk=";
  cargoHash = "sha256-vcpxcRlW1OKoD64owFF6mkxSqmNrvY+y3Ckn5UwEQ50=";
};
```
or
```nix
pkgs.wasm-bindgen-cli.overrideAttrs (pkg: rec {
  src = pkg.src.overrideAttrs (_: {
    version = "0.2.84";
    hash = "sha256-0rK+Yx4/Jy44Fw5VwJ3tG243ZsyOIBBehYU54XP/JGk=";
  });
  cargoDeps = pkg.cargoDeps.overrideAttrs (_: {
    inherit src;
    outputHash = "sha256-vcpxcRlW1OKoD64owFF6mkxSqmNrvY+y3Ckn5UwEQ50=";
  });
});
```
