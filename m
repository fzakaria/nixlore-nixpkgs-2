From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Wed, 16 Nov 2022 19:00:05 +0000
Message-ID: <201536.rc1024399077@nixpkgs.nixlore.dev>
In-Reply-To: <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1024399077
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -41,7 +39,7 @@ let
>        };
>      options.permissions = lib.mkOption
>        { type = fileModeType;
> -        default  = "u+rx,g+x,o+x";
> +        default  = "u+rx,g+rx,o+rx";

I think it might be smarter to ensure that it will always stay readable, rather than just changing it here...
