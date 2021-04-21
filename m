From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alertmanager-bot: pass version and revision variables
Date: Wed, 21 Apr 2021 20:41:53 +0000
Message-ID: <120054.rc617862616@nixpkgs.nixlore.dev>
In-Reply-To: <120054.patch.ea1a726b9c1c@nixpkgs.nixlore.dev>
References: <120054@nixpkgs.nixlore.dev> <120054.patch.ea1a726b9c1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120054#discussion_r617862616
X-GitHub-Login: bjornfor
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

Can you make it an actual array? (With the square brackets.)
