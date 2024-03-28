From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't require ellipsis in NixOS module definitions.
Date: Thu, 28 Mar 2024 15:12:13 +0000
Message-ID: <254212.c2025465299@nixpkgs.nixlore.dev>
In-Reply-To: <254212@nixpkgs.nixlore.dev>
References: <254212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254212#issuecomment-2025465299
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> likely not a breaking change

Many modules will keep working, that is true, but it is a breaking change nonetheless. Consider this module:
```nix
top@{ ... }: {
  foo = { config, ... }: {
    bar = something config top.config.qux;
  }
  qux = <...>;
}
```
By simply merging this PR, we do break it, because `top` will be `{ }`, which has no `.config`.

I think you're right that with better reflection, we could pick the right behavior, but that's not available yet. Unfortunately that means this will be blocked for a long time, considering Nixpkgs' range of Nix version support.
