From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-RFC] maintainer-list: add raitobezarius supportedArchitecture
Date: Wed, 23 Aug 2023 20:43:07 +0000
Message-ID: <251008.rc1303521432@nixpkgs.nixlore.dev>
In-Reply-To: <251008.rc1303385109@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev> <251008.rc1303385109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008#discussion_r1303521432
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14099,6 +14099,8 @@
>      github = "RaitoBezarius";
>      githubId = 314564;
>      name = "Ryan Lahfa";
> +    supportedArchitectures = [ "x86_64-linux" "riscv64-linux" ];
> +    limitedSupportedArchitectures = [ "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ];

That doubly-nested listing is rather hard to understand, and I don't think we need to use the same tiering from https://github.com/NixOS/rfcs/pull/46. How about

```nix
primaryPlatforms = [ ... ];
secondaryPlatforms = [ ... ];
```

Or maybe this would be better, more directly correlating to the expectations:
```nix
# Using these regularly
regularPlatforms = [ ... ];
# I have these available if necessary
availablePlatforms = [ ... ];
```
