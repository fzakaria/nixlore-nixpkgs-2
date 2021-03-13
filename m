From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins: re-add mkTmuxPlugin
Date: Sat, 13 Mar 2021 10:02:00 +0000
Message-ID: <116126.rc593730650@nixpkgs.nixlore.dev>
In-Reply-To: <116126.patch.6413bc090c15@nixpkgs.nixlore.dev>
References: <116126@nixpkgs.nixlore.dev> <116126.patch.6413bc090c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116126#discussion_r593730650
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
> @@ -49,6 +49,8 @@ let
>      }));
>  
>  in rec {
> +  inherit mkTmuxPlugin;

Should we also add the following
```
mkDerivation = throw "tmuxPlugins.mkDerivation is deprecated, use tmuxPlugins.mkTmuxPlugin"; # added 2021-03-13
```
