From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [pre-RFC] maintainer-list: add raitobezarius supportedArchitecture
Date: Wed, 23 Aug 2023 18:18:51 +0000
Message-ID: <251008.rc1303385109@nixpkgs.nixlore.dev>
In-Reply-To: <251008.patch.496ebd91945d@nixpkgs.nixlore.dev>
References: <251008@nixpkgs.nixlore.dev> <251008.patch.496ebd91945d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251008#discussion_r1303385109
X-GitHub-Login: figsoda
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

2 suggestions i have

- `architectures` -> `platforms` to be more consistent with `meta.platforms`, also architecture is sometimes referred to only the `x86_64` and `riscv64` part, but not the kernel
- `limitedSupportArchitectures` feels a bit arbitrary and verbose, having a list of list allows users to have more than 2 tiers of support 

```suggestion
    supportedPlatforms = [
      [ "x86_64-linux" "riscv64-linux" ]
      [ "aarch64-linux" "x86_64-darwin" "aarch64-darwin" ]
    ];
```
