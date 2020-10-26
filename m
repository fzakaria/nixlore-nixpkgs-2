From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: add screen backend
Date: Mon, 26 Oct 2020 21:45:39 +0000
Message-ID: <90430.rc512288427@nixpkgs.nixlore.dev>
In-Reply-To: <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
References: <90430@nixpkgs.nixlore.dev> <90430.patch.3ac1ffe8b22c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90430#discussion_r512288427
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/byobu/default.nix b/pkgs/tools/misc/byobu/default.nix
> @@ -11,26 +16,52 @@ stdenv.mkDerivation rec {
> [...]
>  
> -  buildInputs = [ python3 perl ];
> -  propagatedBuildInputs = [ textual-window-manager ];
> +  buildInputs = [ perl pythonEnv makeWrapper ];
> +  propagatedBuildInputs = [ textual-window-manager screen pythonEnv ];
>  
> -  meta = {
> +  postUnpack = ''

Same here. Seems like this should be `postPatch` instead.
