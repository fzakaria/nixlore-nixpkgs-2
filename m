From: "smancill" <smancill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quilt: wrap all required inputs
Date: Sun, 26 Sep 2021 17:37:29 +0000
Message-ID: <138866.rc716236761@nixpkgs.nixlore.dev>
In-Reply-To: <138866.rc716200321@nixpkgs.nixlore.dev>
References: <138866@nixpkgs.nixlore.dev> <138866.rc716200321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138866#discussion_r716236761
X-GitHub-Login: smancill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/quilt/default.nix b/pkgs/development/tools/quilt/default.nix
> @@ -29,7 +57,8 @@ stdenv.mkDerivation rec {
>        and more.
>      '';
>  
> -    license = lib.licenses.gpl2Plus;
> +    license = licenses.gpl2Plus;
> +    maintainers = with maintainers; [ smancill ];
>      platforms = lib.platforms.all;

I am blind, I don't know why I didn't see that I also needed to remove `lib` from this line (because I did remove it from the `license` line).

Wasn't `nixpkgs-review` supposed to report this kind of small issues? It didn't show me anything.

Anyway, thanks for the catch, I fixed it.
