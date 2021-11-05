From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmedcon: 0.21.0 -> 0.21.2, fix meta.platforms
Date: Fri, 05 Nov 2021 23:26:51 +0000
Message-ID: <144751.rc744023770@nixpkgs.nixlore.dev>
In-Reply-To: <144751.rc743820885@nixpkgs.nixlore.dev>
References: <144751@nixpkgs.nixlore.dev> <144751.rc743820885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144751#discussion_r744023770
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/xmedcon/default.nix b/pkgs/applications/science/medicine/xmedcon/default.nix
> @@ -31,6 +31,6 @@ stdenv.mkDerivation rec {
>      homepage = "https://xmedcon.sourceforge.io/Main/HomePage";
>      license = licenses.lgpl2Plus;
>      maintainers = with maintainers; [ arianvp flokli ];
> -    platforms = with platforms; [ darwin linux ];
> +    platforms = platforms.darwin ++ platforms.linux;

Why? `platforms.unix` includes `cygwin`, `netbsd`, `openbsd` and `redox`, and I doubt we can guarantee this works there.
