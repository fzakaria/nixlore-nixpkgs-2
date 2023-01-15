From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: remove bundled plugins and themes
Date: Sun, 15 Jan 2023 12:35:34 +0000
Message-ID: <210873.rc1070581665@nixpkgs.nixlore.dev>
In-Reply-To: <210873.rc1070581322@nixpkgs.nixlore.dev>
References: <210873@nixpkgs.nixlore.dev> <210873.rc1070581322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210873#discussion_r1070581665
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/wordpress/generic.nix b/pkgs/servers/web-apps/wordpress/generic.nix
> @@ -12,6 +12,15 @@ stdenv.mkDerivation rec {
> [...]
>      runHook preInstall
> 
> +    # remove non-essential plugins and themes
> +    rm -r wp-content/{plugins,themes}
> +    mkdir wp-content/plugins
> +    cat << EOF > wp-content/plugins/index.php
> +    <?php
> +    // Silence is golden.

I guess yes, see upstream file https://github.com/WordPress/WordPress/blob/master/wp-content/themes/index.php
