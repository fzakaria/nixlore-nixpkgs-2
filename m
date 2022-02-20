From: "babbaj" <babbaj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] multimc: init
Date: Sun, 20 Feb 2022 00:38:57 +0000
Message-ID: <160960.rc810553367@nixpkgs.nixlore.dev>
In-Reply-To: <160960.patch.1d880386ea53@nixpkgs.nixlore.dev>
References: <160960@nixpkgs.nixlore.dev> <160960.patch.1d880386ea53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160960#discussion_r810553367
X-GitHub-Login: babbaj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/multimc/default.nix b/pkgs/games/multimc/default.nix
> @@ -0,0 +1,97 @@
> [...]
> +# folder inside `/opt/jdks`. This is one of the paths MultiMC searches for
> +# JVMs, so it should detect these automatically and allow the user to select
> +# one.
> +#
> +# This works better than pointing MultiMC at a JVM inside the nix store, as
> +# doing that may result in said JVM disappearing when the user collects
> +# garbage.
> +jvmSymlinks = stdenv.mkDerivation rec {

This can be implemented with runCommand, similar to how symlinkJoin works
