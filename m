From: "fogti" <fogti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Easier avahi/geoclue/libsecret disabling
Date: Tue, 21 Dec 2021 21:47:17 +0000
Message-ID: <148257.rc773463047@nixpkgs.nixlore.dev>
In-Reply-To: <148257.rc771279480@nixpkgs.nixlore.dev>
References: <148257@nixpkgs.nixlore.dev> <148257.rc771279480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148257#discussion_r773463047
X-GitHub-Login: fogti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/element/element-desktop.nix b/pkgs/applications/networking/instant-messengers/element/element-desktop.nix
> @@ -104,7 +110,11 @@ mkYarnPackage rec {
>      '';
>    };
>  
> -  passthru.updateScript = ./update.sh;
> +  passthru = {
> +    updateScript = ./update.sh;
> +    # keytar is optional while seshat isn't
> +    inherit keytar;

ok, I have checked the hypothesis that this might be unnecessary (https://github.com/zseri/nixpkgs/commit/7ec54080f110120741bd47f69d4231d8693e4a94), and nix still tries to build keytar, which fails if libsecret isn't available, so this workaround is indeed necessary.
