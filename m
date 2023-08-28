From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Mon, 28 Aug 2023 10:55:49 +0000
Message-ID: <251950.c1695485491@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1695485491
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is `update.sh` script working fine? I get an error:
```
./update.sh --owner mastodon --repo mastodon --rev v4.2.0-beta2
Fetching source code v4.2.0-beta2
Creating version.nix
error:
       … while calling the 'derivationStrict' builtin

         at /builtin/derivation.nix:9:12: (source not available)

       … while evaluating derivation 'source-patched'
         whose name attribute is located at /nix/store/ff5rgk5hs6r2gxld6vfzn1gwy1rpn4nc-nixos-22.05.git.644d89c74b6/nixos/pkgs/stdenv/generic/make-derivation.nix:205:7

       … while evaluating attribute 'src' of derivation 'source-patched'

         at /nix/store/ff5rgk5hs6r2gxld6vfzn1gwy1rpn4nc-nixos-22.05.git.644d89c74b6/nixos/pkgs/build-support/trivial-builders.nix:762:14:

          761|     }: stdenvNoCC.mkDerivation {
          762|       inherit name src patches postPatch;
             |              ^
          763|       preferLocalBuild = true;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: hash 'null' does not include a type, nor is the type otherwise known from context

```
