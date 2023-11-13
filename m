From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab: use custom git
Date: Mon, 13 Nov 2023 10:35:13 +0000
Message-ID: <254217.rc1390931905@nixpkgs.nixlore.dev>
In-Reply-To: <254217.rc1388359815@nixpkgs.nixlore.dev>
References: <254217@nixpkgs.nixlore.dev> <254217.rc1388359815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254217#discussion_r1390931905
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/gitlab.nix b/nixos/modules/services/misc/gitlab.nix
> @@ -1130,7 +1131,7 @@ in {
>        }
>      ];
>  
> -    environment.systemPackages = [ pkgs.git gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];
> +    environment.systemPackages = [ git gitlab-rake gitlab-rails cfg.packages.gitlab-shell ];

But we're already passing `pkgs.git` in `systemPackages` now? So just remove it from there?
