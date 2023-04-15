From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mlterm: Add support for many build configuration variables
Date: Sat, 15 Apr 2023 08:04:25 +0000
Message-ID: <226218.rc1167428703@nixpkgs.nixlore.dev>
In-Reply-To: <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
References: <226218@nixpkgs.nixlore.dev> <226218.patch.66d6ebe593b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226218#discussion_r1167428703
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/mlterm/default.nix b/pkgs/applications/terminal-emulators/mlterm/default.nix
> @@ -1,14 +1,82 @@
> [...]
> +, fribidi
> +, enableM17n ? !stdenv.isDarwin
> +, m17n_lib
> +, enableSsh2 ? true
>  , libssh2 #build-in ssh
> -, fcitx5, fcitx5-gtk, ibus, uim #IME
> +, enableFcitx ? !stdenv.isDarwin
> +, fcitx5, fcitx5-gtk

Nit: I'd prefer arguments to be grouped by flags and deps rather than mixed like this.
