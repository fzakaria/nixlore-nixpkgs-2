From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Tue, 28 Mar 2023 21:33:42 +0000
Message-ID: <209870.rc1151173423@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1148651671@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1148651671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1151173423
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -295,6 +312,75 @@ in
> [...]
> +            # This is a separate phase because gcc assembles its phase scripts
> +            # in bash instead of nix (we should fix that).
> +            preFixupPhases = (a.preFixupPhases or []) ++ [ "postPostInstallPhaseXgcc" ];
> +
> +            # This is needed to prevent "error: cycle detected in build of '...-xgcc-....drv'
> +            # in the references of output 'lib' from output 'out'"
> +            postPostInstallPhaseXgcc = ''
> +              find $lib/lib/ -name \*.so\* -exec patchelf --shrink-rpath {} \; || true

I agree.

Unfortunately the names of the phases are written into the `.drv`, so if I make this change it will force a complete rebuild on Hydra.  Are you okay with me doing this as a separate PR, to be merged right after this one?

https://github.com/NixOS/nixpkgs/pull/223634
