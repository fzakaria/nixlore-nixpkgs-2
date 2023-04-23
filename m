From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: Fix install phase parallelism and harden against future failures
Date: Sun, 23 Apr 2023 17:31:37 +0000
Message-ID: <227677.rc1174616907@nixpkgs.nixlore.dev>
In-Reply-To: <227677.rc1174542483@nixpkgs.nixlore.dev>
References: <227677@nixpkgs.nixlore.dev> <227677.rc1174542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227677#discussion_r1174616907
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/default.nix b/pkgs/applications/editors/vim/default.nix
> @@ -50,6 +50,15 @@ stdenv.mkDerivation {
>      ln -s $out/bin/vim $out/bin/vi
>      mkdir -p $out/share/vim
>      cp "${vimrc}" $out/share/vim/vimrc
> +
> +    # Prevent bugs in the upstream makefile from silently failing and missing outputs.

@raboof Here it's hardening from bugs as in future regressions. The two I know about have an upstream fix sent:

 - https://github.com/vim/vim/pull/12288

@dasJ what do you mean? It's not intrinsically linked to parallel building. For example, it's unknown what made https://github.com/NixOS/nixpkgs/issues/227598 fail in a similar way.
