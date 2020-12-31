From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 08:13:34 +0000
Message-ID: <108022.rc550424947@nixpkgs.nixlore.dev>
In-Reply-To: <108022.rc550419898@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev> <108022.rc550419898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#discussion_r550424947
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/trackballs/default.nix b/pkgs/games/trackballs/default.nix
> @@ -1,24 +1,23 @@
> [...]
> -  meta = {
> +  meta = with stdenv.lib; {
>      homepage = "https://trackballs.github.io/";
>      description = "3D Marble Madness clone";
> -    platforms = stdenv.lib.platforms.linux;
> -    license = stdenv.lib.licenses.gpl2;
> +    platforms = platforms.linux;
> +    license = licenses.gpl2;

I will open an issue upstream. Looks like the dev is still active on it. https://github.com/trackballs/trackballs/issues/23
