From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mar1d: 0.2.0 -> 0.3.0
Date: Tue, 20 Apr 2021 22:10:44 +0000
Message-ID: <119979.rc617066161@nixpkgs.nixlore.dev>
In-Reply-To: <119979.rc617058579@nixpkgs.nixlore.dev>
References: <119979@nixpkgs.nixlore.dev> <119979.rc617058579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119979#discussion_r617066161
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/mar1d/default.nix b/pkgs/games/mar1d/default.nix
> @@ -62,9 +39,9 @@ stdenv.mkDerivation rec {
> [...]
>        You must view the world as mario does, as a one dimensional line.
>      '';
> -    homepage = "https://github.com/olynch/fp_mario";
> +    homepage = "https://mar1d.com";
>      license = licenses.agpl3;
>      maintainers = with maintainers; [ taeer ];
> -    platforms = platforms.linux;
> +    platforms = platforms.linux ++ platforms.unix;

Just tracked down where that's defined. I haven't actually tested this on any of the other platforms under "unix" (BSD, SunOS, etc). Should I change this to `platforms.linux ++ platforms.darwin`?
