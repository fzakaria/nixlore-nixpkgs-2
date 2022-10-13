From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Thu, 13 Oct 2022 16:45:02 +0000
Message-ID: <192548.rc994889861@nixpkgs.nixlore.dev>
In-Reply-To: <192548.rc992824942@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev> <192548.rc992824942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#discussion_r994889861
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/gap/default.nix b/pkgs/applications/science/math/gap/default.nix
> @@ -104,34 +123,25 @@ stdenv.mkDerivation rec {
> [...]
> -    # Install config.h, which is not currently handled by `make install-headers`
> -    cp gen/config.h "$out/include/gap"
> -
> -    mkdir -p "$out/bin" "$out/share/gap/"
> -
> -    echo "Copying files to target directory"
> -    cp -ar . "$out/share/gap/build-dir"
> +    # make install creates an empty pkg dir. make check requires a tst dir.

I do not remember why I decided to do things this way. If there is a way to run the tests with the installed version of gap without installing the tests, I agree that that would be better.
