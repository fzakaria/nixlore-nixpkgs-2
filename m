From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: allow updating builtin themes and plugins
Date: Sat, 13 Nov 2021 12:23:07 +0000
Message-ID: <135966.rc748718400@nixpkgs.nixlore.dev>
In-Reply-To: <135966.rc742971356@nixpkgs.nixlore.dev>
References: <135966@nixpkgs.nixlore.dev> <135966.rc742971356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135966#discussion_r748718400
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

The upstream package actually does this right so this should work.

Diff:
```
nix build --out-link original github:NixOS/nixpkgs#wordpress
nix build --out-link modified .#wordpress
diff --color -r original modified
```
looks good.
