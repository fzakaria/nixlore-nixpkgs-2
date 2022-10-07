From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/options/showOption: fix quoting of attr-names that are not identifiers
Date: Fri, 07 Oct 2022 19:45:00 +0000
Message-ID: <194035.r1135005576@nixpkgs.nixlore.dev>
In-Reply-To: <194035@nixpkgs.nixlore.dev>
References: <194035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194035#pullrequestreview-1135005576
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This currently breaks the manual build, since the XSLT processing relies on this in some weird way, you can check with

```
nix-build nixos/release.nix -A manualHTML.x86_64-linux
```

I previously broke the manual in almost the same way when I tried to change the implementation of `showOption` a bit in https://github.com/NixOS/nixpkgs/pull/82461, which was then subsequently reverted in https://github.com/NixOS/nixpkgs/pull/85241. There's also a bug report regarding `showOption` in https://github.com/NixOS/nixpkgs/issues/152649
