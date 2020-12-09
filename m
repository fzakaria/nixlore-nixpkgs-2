From: "tsmanner" <tsmanner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rapidcheck: refactor `postInstall` to install all extras
Date: Wed, 09 Dec 2020 00:14:26 +0000
Message-ID: <106376.rc538906380@nixpkgs.nixlore.dev>
In-Reply-To: <106376.rc538895161@nixpkgs.nixlore.dev>
References: <106376@nixpkgs.nixlore.dev> <106376.rc538895161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106376#discussion_r538906380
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

I originally had tried using `cp`, but you can't filter the files being copied.  Considering that it already depends on `cmake` I was thinking that a dependency on `rsync` at build time would be preferable to having installed the extras includes with the `CMakeLists.txt` files still lying around in there.  The thing I had tried was a recursive `cp` followed by an `rm **/CMakeLists.txt`, but the destination files were read only, so I switched.  If that approach would work by changing the file permissions in `$out` before doing the `rm`, then I'm happy to do that.

I played around with `builtins.filterSource` as well, but it isn't allowed to refer to store paths, so I was left wondering if there was a way to use a nix function to filter that directory, but wasn't sure what to try.
