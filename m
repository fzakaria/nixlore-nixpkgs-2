From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xmedcon: 0.21.0 -> 0.21.2, fix meta.platforms
Date: Wed, 10 Nov 2021 00:52:51 +0000
Message-ID: <144751.rc746162942@nixpkgs.nixlore.dev>
In-Reply-To: <144751.rc743820885@nixpkgs.nixlore.dev>
References: <144751@nixpkgs.nixlore.dev> <144751.rc743820885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144751#discussion_r746162942
X-GitHub-Login: SuperSandro2000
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

platforms.meta is mostly for hydra and for the bigger platforms. Also if we ever get any better cygwin, netbsd, openbsd or redox support it will be a pain adding the platform to 10s of thousands of packages.
