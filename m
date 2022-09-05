From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tokodon: init at 22.11.2
Date: Mon, 05 Sep 2022 09:35:55 +0000
Message-ID: <170466.rc962702742@nixpkgs.nixlore.dev>
In-Reply-To: <170466.rc962598312@nixpkgs.nixlore.dev>
References: <170466@nixpkgs.nixlore.dev> <170466.rc962598312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170466#discussion_r962702742
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tokodon/default.nix b/pkgs/applications/misc/tokodon/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +
> +  nativeBuildInputs = with libsForQt5; [
> +    cmake
> +    extra-cmake-modules
> +    pkg-config
> +  ];
> +
> +  buildInputs = with libsForQt5; [

As you can see here https://github.com/NixOS/nixpkgs/blob/350fd0044447ae8712392c6b212a18bdf2433e71/pkgs/development/libraries/signond/default.nix this package is added to `pkgs/top-level/qt5-packages.nix`. It's referencing qmake without the libsForQt5 prefix
