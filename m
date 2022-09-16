From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wordpress: Add language support
Date: Fri, 16 Sep 2022 09:13:37 +0000
Message-ID: <191079.rc972817180@nixpkgs.nixlore.dev>
In-Reply-To: <191079.patch.4ac641abc5aa@nixpkgs.nixlore.dev>
References: <191079@nixpkgs.nixlore.dev> <191079.patch.4ac641abc5aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191079#discussion_r972817180
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/wordpress.nix b/nixos/modules/services/web-apps/wordpress.nix
> @@ -154,6 +158,40 @@ let
> [...]
> +              # codes.
> +              language-de = pkgs.stdenv.mkDerivation {
> +                name = "language-de";
> +                # Download the language from the Wordpress site. Note the
> +                # specific version string which should correspond to the
> +                # Wordpress package version you're going to use
> +                src = pkgs.fetchurl {
> +                  url = "https://de.wordpress.org/wordpress-6.0.1-de_DE.tar.gz";

```suggestion
                  url = "https://de.wordpress.org/wordpress-${pkgs.wordpress.version}-de_DE.tar.gz";
                  name = "wordpress-${pkgs.wordpress.version}-language-de"
```
name is required to invalidate the hash when wordpress is updated.
