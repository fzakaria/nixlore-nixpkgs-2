From: "kanashimia" <kanashimia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mathematica: Install desktop items
Date: Thu, 02 Dec 2021 03:14:49 +0000
Message-ID: <147641.rc760732082@nixpkgs.nixlore.dev>
In-Reply-To: <147641.rc760728193@nixpkgs.nixlore.dev>
References: <147641@nixpkgs.nixlore.dev> <147641.rc760728193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147641#discussion_r760732082
X-GitHub-Login: kanashimia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/mathematica/default.nix b/pkgs/applications/science/math/mathematica/default.nix
> @@ -92,6 +92,10 @@ stdenv.mkDerivation rec {
>      sed -i -e 's/^PATH=/# PATH=/' MathInstaller
>      sed -i -e 's/\/bin\/bash/\/bin\/sh/' MathInstaller
>  
> +    # Install the desktop items
> +    sed -i -e 's/Executables\/Mathematica/..\/..\/bin\/mathematica/' MathInstaller

Also could even replace all of the `sed` calls to `substituteInPlace` as i see.
