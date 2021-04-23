From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-bot: pass version and revision variables
Date: Fri, 23 Apr 2021 01:23:05 +0000
Message-ID: <120054.rc618862064@nixpkgs.nixlore.dev>
In-Reply-To: <120054.rc618012657@nixpkgs.nixlore.dev>
References: <120054@nixpkgs.nixlore.dev> <120054.rc618012657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120054#discussion_r618862064
X-GitHub-Login: SuperSandro2000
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

See https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-array.md and https://github.com/NixOS/nixpkgs/blob/96f048e3d07c92f86ba85c17438ca7ba963f090f/pkgs/applications/misc/writefreely/default.nix#L20
