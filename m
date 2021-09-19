From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seatd: 0.5.0 -> 0.6.2
Date: Sun, 19 Sep 2021 17:47:15 +0000
Message-ID: <138408.rc711779009@nixpkgs.nixlore.dev>
In-Reply-To: <138408.rc711581377@nixpkgs.nixlore.dev>
References: <138408@nixpkgs.nixlore.dev> <138408.rc711581377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138408#discussion_r711779009
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/seatd/default.nix b/pkgs/applications/misc/seatd/default.nix
> @@ -27,7 +27,11 @@ stdenv.mkDerivation rec {
>  
>    buildInputs = [ systemd ];
>  
> -  mesonFlags = [ "-Dlogind=enabled" "-Dbuiltin=enabled" ];
> +  mesonFlags = [
> +    "-Dlogind=enabled"
> +    "-Dlibseat-logind=systemd"
> +    "-Dbuiltin=enabled"

Good catch! I should be more careful checking Meson output.
