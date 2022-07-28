From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add ELFvx ABIs for PowerPC64
Date: Thu, 28 Jul 2022 19:44:05 +0000
Message-ID: <182807.rc932608962@nixpkgs.nixlore.dev>
In-Reply-To: <182807.patch.569edff2523a@nixpkgs.nixlore.dev>
References: <182807@nixpkgs.nixlore.dev> <182807.patch.569edff2523a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182807#discussion_r932608962
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -63,8 +74,8 @@ rec {
>      isNone         = { kernel = kernels.none; };
>  
>      isAndroid      = [ { abi = abis.android; } { abi = abis.androideabi; } ];
> -    isGnu          = with abis; map (a: { abi = a; }) [ gnuabi64 gnu gnueabi gnueabihf ];
> -    isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
> +    isGnu          = with abis; map (a: { abi = a; }) [ gnuabi64 gnu gnueabi gnueabihf gnuabielfv1 gnuabielfv2 ];
> +    isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 muslabielfv2 ];

```suggestion
    isMusl         = with abis; map (a: { abi = a; }) [ musl musleabi musleabihf muslabin32 muslabi64 ];
```
