From: "nakoo" <nakoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "xorg.xorgserver: 1.20.13 -> 21.1.3"
Date: Tue, 31 May 2022 15:03:19 +0000
Message-ID: <174140.c1142253916@nixpkgs.nixlore.dev>
In-Reply-To: <174140@nixpkgs.nixlore.dev>
References: <174140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174140#issuecomment-1142253916
X-GitHub-Login: nakoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we have enough feedback to stage this at least for unstable.

I am suffering from this issue too. Can I know how to apply this PR to `configuration.nix`? I'm new in NixOS and it's hard to know what I have to change.

I did

```bash
...
let 
  staging = import
    (builtins.fetchTarball https://github.com/nixos/nixpkgs/tarball/staging-next)
    { config.allowUnfree = true; };
in
```

But I'm not sure what I have to change the next since I enabled xserver by `services.xserver.enable = true;`. I added `staging.xorg.xorgserver` into `environment.systemPackages` but Nix didn't build the correct version.
