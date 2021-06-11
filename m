From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-rebuild: Allow remote building when using flakes
Date: Fri, 11 Jun 2021 17:08:42 +0000
Message-ID: <119540.c859722517@nixpkgs.nixlore.dev>
In-Reply-To: <119540@nixpkgs.nixlore.dev>
References: <119540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119540#issuecomment-859722517
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This PR doesn't change behavior if host is not defined and a few people reported success with it, so let's merge it.

This wasn't correct because of the following lines:
```
if [ -z "$buildHost" -a -n "$targetHost" ]; then
    buildHost="$targetHost"
fi
if [ "$targetHost" = localhost ]; then
    targetHost=
fi
if [ "$buildHost" = localhost ]; then
    buildHost=
fi
```
A previous `nixos-rebuild --target-host remote.host --flake <flake>` would build the outputs locally, then nix-copy them over. New behavior would be instantiate the `.drv` and `nix copy` the entire `.drv` closure.

The consequences was that 2000-4400 store paths would need be transferred instead of the previous 100-400 realised paths.
