From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] logrotate service enhancements
Date: Sat, 12 Feb 2022 13:23:16 +0000
Message-ID: <159187.c1037224924@nixpkgs.nixlore.dev>
In-Reply-To: <159187@nixpkgs.nixlore.dev>
References: <159187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159187#issuecomment-1037224924
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@martinetd thanks for this PR :)
AFAICS, you can (some say [should](https://github.com/NixOS/ofborg/issues/368#issuecomment-502472180)) add nixos tests to `passthru.tests`:
```nix
{ passthru.tests = { nixos-logrotate = nixosTests.logrotate; }; }
```
And then build them with `nix -L build -f . logrotate.tests`, or [@ofborg build logrotate.passthru.tests](https://github.com/NixOS/ofborg/issues/368), or [nixpkgs-update](https://github.com/ryantm/nixpkgs-update/pull/118).
Arguably, you might also want to add
```nix
(onFullSupported "nixos.tests.logrotate")
```
to the [Release-critical builds for the NixOS channel](https://github.com/NixOS/nixpkgs/blob/02c881897f51860b3e31ceb9da5d369472ab6e7b/nixos/release-combined.nix#L42-L158) to have it tested by `hydra.nixos.org`.
