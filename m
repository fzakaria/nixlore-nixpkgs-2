From: "GeorgesAlkhouri" <GeorgesAlkhouri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/shadow: refactor login.defs config options
Date: Mon, 27 Feb 2023 08:41:43 +0000
Message-ID: <208363.rc1118429555@nixpkgs.nixlore.dev>
In-Reply-To: <208363.rc1118149443@nixpkgs.nixlore.dev>
References: <208363@nixpkgs.nixlore.dev> <208363.rc1118149443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208363#discussion_r1118429555
X-GitHub-Login: GeorgesAlkhouri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/shadow.nix b/nixos/modules/programs/shadow.nix
> @@ -58,6 +58,17 @@ in
>  
>    options = {
>  
> +    security.loginDefs.extraConfig = mkOption {
> +      default = "";
> +      type = types.lines;

And therefore also melt the hard coded [login.defs](https://github.com/NixOS/nixpkgs/blob/9f1c3c7dad56a197a55def1963d0737ae74f0b7b/nixos/modules/programs/shadow.nix#L19-L44) into an ini settings format with `pkgs.formats.ini`? This would also tackle your other suggestion with the `CHFN_RESTRICT` option.
