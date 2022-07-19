From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mate: reformat nix expressions and use git repository to list versions for the update script
Date: Tue, 19 Jul 2022 16:20:15 +0000
Message-ID: <181225.rc924710420@nixpkgs.nixlore.dev>
In-Reply-To: <181225.rc924340409@nixpkgs.nixlore.dev>
References: <181225@nixpkgs.nixlore.dev> <181225.rc924340409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181225#discussion_r924710420
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/mate/libmatemixer/default.nix b/pkgs/desktops/mate/libmatemixer/default.nix
> @@ -1,6 +1,14 @@
> [...]
> +, stdenv
> +, fetchurl
> +, pkg-config
> +, gettext
> +, glib
> +, alsaSupport ? stdenv.isLinux
> +, alsa-lib
> +, pulseaudioSupport ? config.pulseaudio or true

Never mind. I have found the documentation: https://nixos.org/manual/nix/stable/expressions/language-operators.html.

This `or` is not an operator on itself, but it is an optional part of the syntax of the select (`.`) operator.
