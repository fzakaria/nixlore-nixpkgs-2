From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purescript: build from source
Date: Thu, 09 Jun 2022 08:13:49 +0000
Message-ID: <176998.rc893206232@nixpkgs.nixlore.dev>
In-Reply-To: <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
References: <176998@nixpkgs.nixlore.dev> <176998.patch.29ce14389a8c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176998#discussion_r893206232
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/purescript/purescript/default.nix b/pkgs/development/compilers/purescript/purescript/default.nix
> @@ -1,57 +1,53 @@
> [...]
> +, pkgs
> +, lib
>  
> -# from justinwoo/easy-purescript-nix
> -# https://github.com/justinwoo/easy-purescript-nix/blob/d383972c82620a712ead4033db14110497bc2c9c/purs.nix
> +# set to true for a much smaller closure (2 builds instead of 121) at
> +# the expense of risky version-constraint jailbreaking
> +, useJailbreak ? false

In my opinion, we should remove this flag and either provide the jailbroken or non-jailbroken build.  I think it will likely be too much work to maintain both builds, and most users will only ever use whatever we make the default.

We should probably just use the non-jailbroken build, since that is what upstream would likely prefer us to use.
