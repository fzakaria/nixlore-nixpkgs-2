From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bitwarden: build from source
Date: Thu, 16 Feb 2023 03:02:26 +0000
Message-ID: <212712.rc1107956495@nixpkgs.nixlore.dev>
In-Reply-To: <212712.rc1107879149@nixpkgs.nixlore.dev>
References: <212712@nixpkgs.nixlore.dev> <212712.rc1107879149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212712#discussion_r1107956495
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-keyring/default.nix b/pkgs/desktops/gnome/core/gnome-keyring/default.nix
> @@ -78,7 +79,7 @@ stdenv.mkDerivation rec {
>    '';
>  
>    # Use wrapped gnome-keyring-daemon with cap_ipc_lock=ep
> -  postFixup = ''
> +  postFixup = lib.optional useWrappedDaemon ''

Amended, thanks!
