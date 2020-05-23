From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: 2.94 -> 3.00
Date: Sat, 23 May 2020 18:43:08 +0000
Message-ID: <88701.rc429568955@nixpkgs.nixlore.dev>
In-Reply-To: <88701.rc429566257@nixpkgs.nixlore.dev>
References: <88701@nixpkgs.nixlore.dev> <88701.rc429566257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88701#discussion_r429568955
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/transmission/default.nix b/pkgs/applications/networking/p2p/transmission/default.nix
> @@ -1,47 +1,83 @@
> [...]
> +  ++ lib.optionals enableQt [ qt5.wrapQtAppsHook ]
> +  ;
> +
> +  buildInputs = [
> +    openssl
> +    curl
> +    libevent
> +    inotify-tools

Indeed. Thanks for noticing this.
Thanks to this remark I also noticed `systemd` should be guarded by `stdenv.isLinux`.
