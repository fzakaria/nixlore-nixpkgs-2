From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vim: Fix install phase parallelism and harden against future failures
Date: Sun, 23 Apr 2023 09:57:56 +0000
Message-ID: <227677.rc1174549073@nixpkgs.nixlore.dev>
In-Reply-To: <227677.rc1174542483@nixpkgs.nixlore.dev>
References: <227677@nixpkgs.nixlore.dev> <227677.rc1174542483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227677#discussion_r1174549073
X-GitHub-Login: dasJ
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

If so I'd also link from common.nix in line 13
