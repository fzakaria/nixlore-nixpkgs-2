From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s2n-tls: 1.3.30 -> 1.3.31
Date: Wed, 04 Jan 2023 06:07:06 +0000
Message-ID: <206651.c1370521732@nixpkgs.nixlore.dev>
In-Reply-To: <206651@nixpkgs.nixlore.dev>
References: <206651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206651#issuecomment-1370521732
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Somehow after this commit my `aarch64-darwin` wants to rebuild both `aws-sdk-cpp` and `nix`, even though they are built by hydra with no issues:

```
$ nix-env --install --attr nixpkgs.working-environment --dry-run
(dry run; not doing anything)
replacing old 'working-environment'
installing 'working-environment'
these 3 derivations will be built:
  /nix/store/yd9lwxrzwl4fqv4y7jsdi5mszxci9ca7-aws-sdk-cpp-1.9.294.drv
  /nix/store/31r0fd0f0q96ixmihp4zlv5fk6xkhw5h-nix-2.12.0.drv
  /nix/store/qch23y4gd4nd9xhkg4zsn3q5ajh9264r-working-environment.drv
these 55 paths will be fetched (64.71 MiB download, 959.60 MiB unpacked):
  ...
```

The derivation path is also different from hydra, which has:

```
/nix/store/lv533kzk7czhx9mrvv3jy75ayzr4hbfi-aws-sdk-cpp-1.9.294.drv
```

* https://hydra.nixos.org/build/203715532#tabs-details

Git bisect points to this commit as the first point where it started.

Any idea what would cause this?
