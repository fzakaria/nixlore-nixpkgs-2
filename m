From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nix: fixup sandbox dns resolution failure
Date: Thu, 16 Sep 2021 15:48:54 +0000
Message-ID: <137197.rc710247215@nixpkgs.nixlore.dev>
In-Reply-To: <137197.rc709868646@nixpkgs.nixlore.dev>
References: <137197@nixpkgs.nixlore.dev> <137197.rc709868646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137197#discussion_r710247215
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -229,18 +229,26 @@ in rec {
> [...]
> +    ];
>    });
>  
>    nixUnstable = lib.lowPrio (callPackage common rec {
>      pname = "nix";
>      version = "2.4${suffix}";
> -    suffix = "pre20210908_${lib.substring 0 7 src.rev}";
> +    suffix = "pre20210915_d2c8eed";

Thanks for catching that, I fixed
