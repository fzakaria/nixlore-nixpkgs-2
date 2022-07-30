From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vte, gnome-console: add darwin support
Date: Sat, 30 Jul 2022 20:48:21 +0000
Message-ID: <183352.rc933886702@nixpkgs.nixlore.dev>
In-Reply-To: <183352.rc933885172@nixpkgs.nixlore.dev>
References: <183352@nixpkgs.nixlore.dev> <183352.rc933885172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183352#discussion_r933886702
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/vte/default.nix b/pkgs/development/libraries/vte/default.nix
> @@ -78,6 +78,8 @@ stdenv.mkDerivation rec {
>  
>    mesonFlags = lib.optionals (!systemdSupport) [
>      "-D_systemd=false"
> +  ] ++ lib.optionals stdenv.isDarwin [
> +    "-D_b_symbolic_functions=false"

Done.
