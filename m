From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam: fix opengl inside pressure-vessel
Date: Tue, 02 Aug 2022 20:49:05 +0000
Message-ID: <184842.rc936014573@nixpkgs.nixlore.dev>
In-Reply-To: <184842.patch.7df47f56882c@nixpkgs.nixlore.dev>
References: <184842@nixpkgs.nixlore.dev> <184842.patch.7df47f56882c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184842#discussion_r936014573
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix b/pkgs/build-support/build-fhs-userenv-bubblewrap/env.nix
> @@ -50,7 +50,8 @@ let
>      ];
>  
>    ldconfig = writeShellScriptBin "ldconfig" ''
> -    exec ${pkgs.glibc.bin}/bin/ldconfig -f /etc/ld.so.conf -C /etc/ld.so.cache "$@"
> +    # due to a glibc bug, 64-bit ldconfig complains about patchelf'd 32-bit libraries, so we're using 32-bit ldconfig
> +    exec ${pkgsi686Linux.glibc.bin}/bin/ldconfig -f /etc/ld.so.conf -C /etc/ld.so.cache "$@"

this probably should have been a separate commit, but too late now.
