From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnec2c: init at 4.4.12
Date: Sat, 31 Dec 2022 19:20:51 +0000
Message-ID: <208365.rc1059673124@nixpkgs.nixlore.dev>
In-Reply-To: <208365.rc1059522458@nixpkgs.nixlore.dev>
References: <208365@nixpkgs.nixlore.dev> <208365.rc1059522458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208365#discussion_r1059673124
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/xnec2c/default.nix b/pkgs/applications/science/physics/xnec2c/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  buildInputs = [ gtk3 openblas ];
> +
> +  meta = with lib; {
> +    homepage = "https://www.xnec2c.org/";
> +    description = "Graphical antenna simulation";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ mvs ];
> +    platforms = platforms.unix;

The `INSTALL` file specifically refers to creating fat binaries on MacOS X.

The latest `configure.ac` in the development branch contains code to deal with some of its peculiarities. I assume that compilation on Darwin is going to be fixed with the next release. At least the dependency on `<link.h>` has been removed.
