From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix bash completion for stable nix-* commands with Nix 2.4
Date: Fri, 26 Nov 2021 13:32:05 +0000
Message-ID: <147459.rc757499299@nixpkgs.nixlore.dev>
In-Reply-To: <147459.rc757421331@nixpkgs.nixlore.dev>
References: <147459@nixpkgs.nixlore.dev> <147459.rc757421331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147459#discussion_r757499299
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/nix-daemon.nix b/nixos/modules/services/misc/nix-daemon.nix
> @@ -546,7 +546,7 @@ in
>        [ nix
>          pkgs.nix-info
>        ]
> -      ++ optional (config.programs.bash.enableCompletion && !versionAtLeast nixVersion "2.4pre") pkgs.nix-bash-completions;
> +      ++ optional (config.programs.bash.enableCompletion) pkgs.nix-bash-completions;

I am going to merge this as-is considering that this is a really small nitpick (I also kinda prefer the way it currently is, I think it is easier to read).
