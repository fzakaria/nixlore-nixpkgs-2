From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Xsessions rework
Date: Sat, 13 Feb 2021 10:13:10 +0000
Message-ID: <102322.rc575649205@nixpkgs.nixlore.dev>
In-Reply-To: <102322.rc570305046@nixpkgs.nixlore.dev>
References: <102322@nixpkgs.nixlore.dev> <102322.rc570305046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322#discussion_r575649205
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

It works for me from `master`. What error do you get / in what way does it fail?
Note: If you just get a black screen, then everything is working (`xmonad` is a rather minimal window manager).
