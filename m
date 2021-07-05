From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Fix GHC not building with musl
Date: Mon, 05 Jul 2021 02:06:19 +0000
Message-ID: <129289.c873728853@nixpkgs.nixlore.dev>
In-Reply-To: <129289@nixpkgs.nixlore.dev>
References: <129289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129289#issuecomment-873728853
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Will need to target `staging` as this is a mass rebuild (probably via  `pandoc`? I haven't investigated yet).

**Edit:** OK, investigated:

Indeed it's via `pandoc`, e.g.

```
  /nix/store/4qwgwxajaar8jl2igs1ilii3xcapzszd-pandoc-2.14.0.2.drv
  /nix/store/3rwp9r2x0zap0baf9yv0kgw0r7qwqxws-xen-4.10.4.drv
```

It's actually "only" 500 non-`haskellPackages` being rebuilt per architecture.
