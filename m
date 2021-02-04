From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xsessions rework
Date: Thu, 04 Feb 2021 15:16:20 +0000
Message-ID: <102322.rc570305046@nixpkgs.nixlore.dev>
In-Reply-To: <102322.patch.b4eea4b83190@nixpkgs.nixlore.dev>
References: <102322@nixpkgs.nixlore.dev> <102322.patch.b4eea4b83190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322#discussion_r570305046
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/display-managers/default.nix b/nixos/modules/services/x11/display-managers/default.nix
> @@ -441,39 +430,60 @@ in
> [...]
> -                  providedSessions = [ sessionName ];
> -                })
> -            )
> +          builtins.map
> +            ({dm, wm}: optional dm.supportExternalWM
> +              (let
> +                sessionName = "${dm.name}+${wm.name}";
> +                startup = dm.genStart wm.bin;

shouldn't this be `wm.start` instead of `wm.bin`?
