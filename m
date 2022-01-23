From: "ean" <ean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/locate Add support for plocate
Date: Sun, 23 Jan 2022 10:56:03 +0000
Message-ID: <156185.rc790259545@nixpkgs.nixlore.dev>
In-Reply-To: <156185.rc790210248@nixpkgs.nixlore.dev>
References: <156185@nixpkgs.nixlore.dev> <156185.rc790210248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156185#discussion_r790259545
X-GitHub-Login: ean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/locate.nix b/nixos/modules/misc/locate.nix
> @@ -188,24 +190,25 @@ in {
> [...]
>      nixpkgs.config = { locate.dbfile = cfg.output; };
>  
>      environment.systemPackages = [ cfg.locate ];
>  
> -    environment.variables = mkIf (!isMLocate)
> +    environment.variables = mkIf (!isMorPLocate)
>        { LOCATE_PATH = cfg.output;
>        };

I ended up running `nixfmt` on the entire file. I found multiple similar cases.
This is in a separate commit to clearly separate functional and stylistic changes.
