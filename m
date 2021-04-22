From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-bot: pass version and revision variables
Date: Thu, 22 Apr 2021 10:16:02 +0000
Message-ID: <120054.rc618270941@nixpkgs.nixlore.dev>
In-Reply-To: <120054.rc618012657@nixpkgs.nixlore.dev>
References: <120054@nixpkgs.nixlore.dev> <120054.rc618012657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120054#discussion_r618270941
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/alertmanager-bot/default.nix b/pkgs/servers/monitoring/alertmanager-bot/default.nix
> @@ -17,6 +17,8 @@ buildGoModule rec {
>      sed "s;/templates/default.tmpl;$out/share&;" -i cmd/alertmanager-bot/main.go
>    '';
>  
> +  buildFlagsArray = "-ldflags=-X main.Version=v${version} -X main.Revision=${src.rev}";
> +

@SuperSandro2000 In all of the packages using `buildGoModule` in `nixpkgs` I've looked through `buildFlagsArray` is an attribute of the `buildGoModule`. Could you please explain why you are suggesting to put it into `preBuild`? Is this some new convention?
