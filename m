From: "linsui" <linsui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Sun, 13 Nov 2022 15:49:17 +0000
Message-ID: <201033.rc1020924273@nixpkgs.nixlore.dev>
In-Reply-To: <201033.rc1020913217@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev> <201033.rc1020913217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#discussion_r1020924273
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/firefox.nix b/nixos/modules/programs/firefox.nix
> @@ -49,42 +51,106 @@ in {
> [...]
>      };
>    };
>  
>    config = mkIf cfg.enable {
> -    environment.systemPackages = [ cfg.package ];
> +    environment.systemPackages = [
> +      (cfg.package.override {
> +        extraPrefs = cfg.autoConfig;

AutoConfig in etc requires a patch so we should ask firefox maintains. @lovesegfault @mweinelt
