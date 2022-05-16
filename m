From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos:nixos-rebuild: allow switching to a specific generation number
Date: Mon, 16 May 2022 05:50:23 +0000
Message-ID: <105910.rc873342836@nixpkgs.nixlore.dev>
In-Reply-To: <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
References: <105910@nixpkgs.nixlore.dev> <105910.patch.487a3e98a06e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105910#discussion_r873342836
X-GitHub-Login: Mic92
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

Interestingly jq is already in $PATH in my nixos-rebuild. Where does it come from when it's not in this list?
