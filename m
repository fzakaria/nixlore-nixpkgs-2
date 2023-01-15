From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: remove bundled plugins and themes
Date: Sun, 15 Jan 2023 12:33:34 +0000
Message-ID: <210873.rc1070581322@nixpkgs.nixlore.dev>
In-Reply-To: <210873.patch.1754920c76b6@nixpkgs.nixlore.dev>
References: <210873@nixpkgs.nixlore.dev> <210873.patch.1754920c76b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210873#discussion_r1070581322
X-GitHub-Login: mohe2015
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

is that a safety net to prevent directory listing?
