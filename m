From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 08:09:24 +0000
Message-ID: <105910.rc873440592@nixpkgs.nixlore.dev>
In-Reply-To: <105910.rc873342836@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.rc873342836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873440592
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nixos-rebuild/default.nix b/pkgs/os-specific/linux/nixos-rebuild/default.nix
> @@ -19,7 +21,7 @@ substituteAll {
>    nix_x86_64_linux = fallback.x86_64-linux;
>    nix_i686_linux = fallback.i686-linux;
>    nix_aarch64_linux = fallback.aarch64-linux;
> -  path = lib.makeBinPath [ coreutils gnused gnugrep ];
> +  path = lib.makeBinPath [ coreutils gnused gnugrep jq util-linux ];

Interesting... It previously was in this list, but it got removed with c75bc3abc760a07eb7afc0be26eb1813a9867a84 because it was no longer in use.
