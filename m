From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] darwin.stdenv: Darwin stdenv rework
Date: Fri, 30 Jun 2023 13:31:18 +0000
Message-ID: <240433.rc1247869704@nixpkgs.nixlore.dev>
In-Reply-To: <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
References: <240433@nixpkgs.nixlore.dev> <240433.patch.ebc1bcf409aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240433#discussion_r1247869704
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
> @@ -314,495 +368,1016 @@ rec {
> [...]
> +        cctools-port
> +        dyld
>          libtapi
> -      ] ++ lib.optional useAppleSDKLibs objc4
> +        locale
> +        system_cmds
> +      ]
> +      ++ lib.optional useAppleSDKLibs objc4

Nit:

```suggestion
      ++ lib.optionals useAppleSDKLibs [ objc4 ]
```

Unless I know that it's exactly one item and will always stay that way, I'd use `optionals`. `optional` signifies to me that there's some deeper meaning behind it being exactly one element.
