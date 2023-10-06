From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] procps4: Init at 4.0.4
Date: Fri, 06 Oct 2023 12:06:49 +0000
Message-ID: <256065.rc1348634469@nixpkgs.nixlore.dev>
In-Reply-To: <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
References: <256065@nixpkgs.nixlore.dev> <256065.patch.e5ee2e443b79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256065#discussion_r1348634469
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/procps-ng/4.nix b/pkgs/os-specific/linux/procps-ng/4.nix
> @@ -0,0 +1,60 @@
> [...]
> +  # procps is mostly Linux-only. Most commands require a running Linux
> +  # system (or very similar like that found in Cygwin). The one
> +  # exception is ‘watch’ which is portable enough to run on pretty much
> +  # any UNIX-compatible system.
> +, watchOnly ? !(stdenv.isLinux || stdenv.isCygwin)
> +}:
> +
> +stdenv.mkDerivation rec {

I think the `finalAttrs` might be preferred over `rec` nowadays.
