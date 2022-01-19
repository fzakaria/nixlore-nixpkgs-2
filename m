From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doublecmd: init at 1.0.2
Date: Wed, 19 Jan 2022 14:31:30 +0000
Message-ID: <153228.rc787802436@nixpkgs.nixlore.dev>
In-Reply-To: <153228.rc786592694@nixpkgs.nixlore.dev>
References: <153228@nixpkgs.nixlore.dev> <153228.rc786592694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153228#discussion_r787802436
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/double-commander/default.nix b/pkgs/applications/misc/double-commander/default.nix
> @@ -0,0 +1,104 @@
> [...]
> +  stdenv, lib
> +  , fetchFromGitHub
> +  , fpc, lazarus
> +  , which, autoPatchelfHook
> +  , libqt5pas, qt5, gtk2, dbus
> +}:
> +
> +let qtLazarus = lazarus.override {

By default [lazarus has withQt = false](https://github.com/NixOS/nixpkgs/blob/7c2dcbc467cb6cfe6161d5164bd0ff21635acca9/pkgs/development/compilers/fpc/lazarus.nix#L5) so I thought I had to set it to true to get qt support? Or is that flag for something else?
