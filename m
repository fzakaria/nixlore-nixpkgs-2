From: "tsmanner" <tsmanner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidcheck: refactor `postInstall` to install all extras
Date: Wed, 09 Dec 2020 00:21:37 +0000
Message-ID: <106376.rc538909136@nixpkgs.nixlore.dev>
In-Reply-To: <106376.rc538895161@nixpkgs.nixlore.dev>
References: <106376@nixpkgs.nixlore.dev> <106376.rc538895161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106376#discussion_r538909136
X-GitHub-Login: tsmanner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rapidcheck/default.nix b/pkgs/development/libraries/rapidcheck/default.nix
> @@ -11,10 +11,12 @@ stdenv.mkDerivation rec {
> [...]
> -  nativeBuildInputs = [ cmake ];
> +  nativeBuildInputs = [ cmake rsync ];
>  
> +  # Install the extras headers
>    postInstall = ''
> -    cp ../extras/boost_test/include/rapidcheck/boost_test.h $out/include/rapidcheck
> +    cd $src
> +    rsync --filter="- **CMakeLists.txt" -acRv extras $out

I tried with the `chmod +w` and `rm` for the `CMakeLists.txt` files and it is producing the same result as the `rsync`, just in a more roundabout way.
