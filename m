From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fluent-icon-theme: init at 2022-02-28
Date: Tue, 30 Aug 2022 00:13:42 +0000
Message-ID: <188852.rc957894302@nixpkgs.nixlore.dev>
In-Reply-To: <188852.rc957882415@nixpkgs.nixlore.dev>
References: <188852@nixpkgs.nixlore.dev> <188852.rc957882415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188852#discussion_r957894302
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/fluent-icon-theme/default.nix b/pkgs/data/icons/fluent-icon-theme/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +, stdenvNoCC
> +, fetchFromGitHub
> +, gtk3
> +, hicolor-icon-theme
> +, jdupes
> +, roundedIcons ? false
> +, blackPanelIcons ? false
> +, colorVariant ? []

I have `grep`ed for `colorVariant` in the `pkgs/data/icons/` directory and it looks like all the ones that have a `colorVariants` argument (`qogir-icon-theme`, `tela-circle-icon-theme`, `vimix-icon-theme` and `colloid-icon-theme`) also have it in plural. So I would write this one in plural too, to fit with the others.

Furthermore: if the user may use only one at a time, then this argument should not be a list but only the one color variant.
