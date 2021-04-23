From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-bot: pass version and revision variables
Date: Fri, 23 Apr 2021 23:15:51 +0000
Message-ID: <120054.rc619537516@nixpkgs.nixlore.dev>
In-Reply-To: <120054.patch.ea1a726b9c1c@nixpkgs.nixlore.dev>
References: <120054@nixpkgs.nixlore.dev> <120054.patch.ea1a726b9c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120054#discussion_r619537516
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/alertmanager-bot/default.nix b/pkgs/servers/monitoring/alertmanager-bot/default.nix
> @@ -17,6 +17,12 @@ buildGoModule rec {
>      sed "s;/templates/default.tmpl;$out/share&;" -i cmd/alertmanager-bot/main.go
>    '';
>  
> +  preBuild = ''
> +    export buildFlagsArray=(
> +      "-ldflags=-X main.Version=v${version} -X main.Revision=${src.rev}"

```suggestion
      "-ldflags=-s -w -X main.Version=v${version} -X main.Revision=${src.rev}"
```

We don't need debug information.
