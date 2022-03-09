From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types.package: only call toDerivation when necessary
Date: Wed, 09 Mar 2022 14:52:39 +0000
Message-ID: <163443.c1063002458@nixpkgs.nixlore.dev>
In-Reply-To: <163443@nixpkgs.nixlore.dev>
References: <163443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163443#issuecomment-1063002458
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * strings with context containing a path, such as `"${pkgs.foo}/bin/foo"`

I don't think that's supported if they're not top-level store paths:
```
> lib.isStorePath "${pkgs.hello}/bin/hello"
false
```

But `"${pkgs.hello}"` or `toString pkgs.hello` would be.

> Note that `getContext` isn't supported by all Nix versions.

It was introduced in 2.3; doesn't nixpkgs assume a lower bound on the nix version used to evaluate it?
