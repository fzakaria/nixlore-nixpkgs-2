From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cpu-x: 4.5.1 -> 4.5.2
Date: Wed, 30 Nov 2022 16:08:13 +0000
Message-ID: <202330.rc1036166025@nixpkgs.nixlore.dev>
In-Reply-To: <202330.rc1029327119@nixpkgs.nixlore.dev>
References: <202330@nixpkgs.nixlore.dev> <202330.rc1029327119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202330#discussion_r1036166025
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cpu-x/default.nix b/pkgs/applications/misc/cpu-x/default.nix
> @@ -9,15 +9,20 @@
>  , libXtst
>  }:
>  
> +# Known issues:
> +# - The daemon can't be started from the GUI, because pkexec requires a shell
> +#   registered in /etc/shells. The nix's bash is not in there when running
> +#   cpu-x from nixpkgs.

pkexec cannot work on non-nixos at all, as polkit configuration is located in /etc. So a nixos-only solution is ok imo
