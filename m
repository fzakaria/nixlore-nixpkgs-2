From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audacious: migrate to meson build system, refactor
Date: Fri, 05 Aug 2022 12:27:09 +0000
Message-ID: <185165.rc938762068@nixpkgs.nixlore.dev>
In-Reply-To: <185165.patch.b8dc7a5e88a8@nixpkgs.nixlore.dev>
References: <185165@nixpkgs.nixlore.dev> <185165.patch.b8dc7a5e88a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185165#discussion_r938762068
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25959,6 +25959,8 @@ with pkgs;
>    aucatctl = callPackage ../applications/audio/aucatctl { };
>  
>    audacious = libsForQt5.callPackage ../applications/audio/audacious { };
> +  audacious-bare = libsForQt5.callPackage ../applications/audio/audacious/player.nix { };
> +  audacious-plugins = libsForQt5.callPackage ../applications/audio/audacious/plugins.nix { };

I am exposing those derivations for convenience, but we can also not chose to not expose them. Specially `audacious-bare` is kinda useless right now since it fails with:

```
ERROR plugin-init.cc:155 [start_required]: No output plugin found.
(Did you forget to install audacious-plugins?)
zsh: abort (core dumped)  ./result/bin/audacious
```
