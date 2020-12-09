From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidcheck: refactor `postInstall` to install all extras
Date: Wed, 09 Dec 2020 03:13:00 +0000
Message-ID: <106376.rc538972831@nixpkgs.nixlore.dev>
In-Reply-To: <106376.rc538895161@nixpkgs.nixlore.dev>
References: <106376@nixpkgs.nixlore.dev> <106376.rc538895161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106376#discussion_r538972831
X-GitHub-Login: SuperSandro2000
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

It is preferable to only use rsync if there is no other way. 4 Lines bash instead is fine for me.
