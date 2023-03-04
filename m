From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: set environment variables in zshenv instead of zprofile
Date: Sat, 04 Mar 2023 01:15:52 +0000
Message-ID: <217205.rc1125189715@nixpkgs.nixlore.dev>
In-Reply-To: <217205.rc1121369702@nixpkgs.nixlore.dev>
References: <217205@nixpkgs.nixlore.dev> <217205.rc1121369702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217205#discussion_r1125189715
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -42,7 +42,7 @@ stdenv.mkDerivation {
>      "--enable-multibyte"
>      "--with-tcsetpgrp"
>      "--enable-pcre"
> -    "--enable-zprofile=${placeholder "out"}/etc/zprofile"
> +    "--enable-zshenv=${placeholder "out"}/etc/zshenv"

> > We would also need to move /etc/zprofile in the zsh module to /etc/zshenv and deprecate its use there in case people have added to environment.etc.zprofile.text i.e. by doing a warning.
> 
> I do not understand what you suggest doing and the reason behind it. Could you elaborate them?
> 
> > This file currently also sources /etc/zprofile.local which would need to deprecate with a warning as well.
> 
> Why does that file need to be deperated?

I think the concern is with non-NixOS. With the changes in this PR, Zsh no longer reads `$out/etc/zprofile` (note the `$out`. It differentiates Nix's `/etc` and the host's `/etc`).  `environment.etc.zprofile.text`, as well as `environment.etc.zprofile.source`, both of which modify `$out/etc/zprofile`, no longer have any effect. All configurations that currently use `environment.etc.zprofile` would be surprised to see this setting suddenly have no effect.

This is not an issue on NixOS because in NixOS `$out/etc/zprofile` and `/etc/zprofile` are effectively the same. When built without `--enable-zprofile=/some/path`, Zsh will read `/etc/zprofile` instead[^1], which means `environment.etc.zprofile` on NixOS still works.

[^1]: https://github.com/zsh-users/zsh/blob/86a5278f9f5ab516ff2b099d64af2d5567983b5a/INSTALL#L439
