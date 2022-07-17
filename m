From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] navidrome: Compile server binary and frontend from source
Date: Sun, 17 Jul 2022 07:06:45 +0000
Message-ID: <181780.rc922781871@nixpkgs.nixlore.dev>
In-Reply-To: <181780.patch.afb1e98ec29c@nixpkgs.nixlore.dev>
References: <181780@nixpkgs.nixlore.dev> <181780.patch.afb1e98ec29c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181780#discussion_r922781871
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/misc/navidrome/default.nix b/pkgs/servers/misc/navidrome/default.nix
> @@ -1,48 +1,48 @@
> [...]
> -stdenv.mkDerivation rec {
> +buildGoModule rec {
>    pname = "navidrome";
> -  version = "0.47.5";
> +  version = import ./version.nix;
>  
> +  # Can't use -trimpath because tests require accurate working dir.
> +  allowGoReference = true;

This leaves `go` as part of the runtime closure, which adds an extra ~500MB.
