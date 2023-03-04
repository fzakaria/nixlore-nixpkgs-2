From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Sat, 04 Mar 2023 11:09:14 +0000
Message-ID: <217205.rc1125443669@nixpkgs.nixlore.dev>
In-Reply-To: <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.patch.8e2e741ab5bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1125443669
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation {
>      "--enable-multibyte"
>      "--with-tcsetpgrp"
>      "--enable-pcre"
> -    "--enable-zprofile=${placeholder "out"}/etc/zprofile"

I still have the gut feeling that this new behavior will break someones use case as in https://xkcd.com/1172/. So better have a changelog in `nixos/doc/manual/release-notes/rl-2305.section.md` for zsh to document the change behavior.
