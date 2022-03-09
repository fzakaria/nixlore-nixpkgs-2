From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platforms.nix: use {} on failed detection instead of silently assuming pc
Date: Wed, 09 Mar 2022 02:16:35 +0000
Message-ID: <161156.rc822231651@nixpkgs.nixlore.dev>
In-Reply-To: <161156.rc820286987@nixpkgs.nixlore.dev>
References: <161156@nixpkgs.nixlore.dev> <161156.rc820286987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161156#discussion_r822231651
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/platforms.nix b/lib/systems/platforms.nix
> @@ -521,5 +521,7 @@ rec {
>  
>      else if platform.parsed.cpu == lib.systems.parse.cpuTypes.powerpc64le then powernv
>  
> -    else pc;
> +    else if platform.isAvr then pc   # not sure this is right, but preserves existing behavior

Done.
