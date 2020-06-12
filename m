From: "jakefwoods" <jakefwoods@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/undervolt: misc cleanups / fixes
Date: Fri, 12 Jun 2020 01:39:03 +0000
Message-ID: <90144.rc439162245@nixpkgs.nixlore.dev>
In-Reply-To: <90144.patch.afae933693b8@nixpkgs.nixlore.dev>
References: <90144@nixpkgs.nixlore.dev> <90144.patch.afae933693b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90144#discussion_r439162245
X-GitHub-Login: jakefwoods
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/undervolt.nix b/nixos/modules/services/hardware/undervolt.nix
> @@ -32,58 +46,58 @@ in {
>      };
>  
>      coreOffset = mkOption {
> -      type = types.nullOr types.str;
> +      type = types.nullOr types.int;

Originally I was worried that moving to `int` would prevent us from using fractional values (i.e. "-75.5").

But looking at the undervolt source code these flags are parsed as integers anyway so this seems like a good change :+1:
