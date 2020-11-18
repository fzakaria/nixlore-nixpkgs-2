From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/defaults: init
Date: Wed, 18 Nov 2020 00:17:09 +0000
Message-ID: <101127.rc525611077@nixpkgs.nixlore.dev>
In-Reply-To: <101127.patch.f6e48f893d55@nixpkgs.nixlore.dev>
References: <101127@nixpkgs.nixlore.dev> <101127.patch.f6e48f893d55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101127#discussion_r525611077
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -336,10 +336,16 @@ rec {
> [...]
>      };
>  
> -    shellPackage = package // {
> -      check = x: (package.check x) && (hasAttr "shellPath" x);
> +    packageWithAttr = type: attr: package // {
> +      name = "${type}Package";
> +      description = "${type} package";
> +      check = x: package.check x && hasAttr attr x;

Can we generate a meaningful error message here? I know that this will complain about the invalid type but as it is likely that someone adds a new editor without knowing about the new passthru's it might be good to tell the user what is required.
