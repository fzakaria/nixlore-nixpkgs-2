From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Thu, 04 Nov 2021 15:50:19 +0000
Message-ID: <135966.rc742971356@nixpkgs.nixlore.dev>
In-Reply-To: <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.patch.78cdbf1ec89a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r742971356
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/default.nix b/pkgs/servers/web-apps/wordpress/default.nix
> @@ -12,17 +19,23 @@ stdenv.mkDerivation rec {
>    installPhase = ''
>      mkdir -p $out/share/wordpress
>      cp -r . $out/share/wordpress
> +    rm -r $out/share/wordpress/wp-content/plugins/*
> +    rm -r $out/share/wordpress/wp-content/themes/*
> +    ${lib.concatMapStringsSep "\n" (theme: "cp -r ${theme} $out/share/wordpress/wp-content/themes/${theme.passthru.wpName or theme.pname}") wpThemes}

It's been a (short) while but I think I'm currently breaking theme config for the built-in themes. maybe set wpThemes to null by default and only do these four lines here if it's not the default. Then users won't have the benefit of this when they're just using the wordpress package but we can at least hide this **really important** bugfix here without breaking existing users on accident. 

The bugfix is that the directory name doesn't contain the version as some themes/plugins are stupid enough to use that to find their config in the db.
