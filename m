From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Update idevicerestore to 1.0.0 (+ required libraries to latest stable releases)
Date: Sun, 06 Dec 2020 01:59:51 +0000
Message-ID: <105846.rc536933468@nixpkgs.nixlore.dev>
In-Reply-To: <105846.patch.6e72d500c21e@nixpkgs.nixlore.dev>
References: <105846@nixpkgs.nixlore.dev> <105846.patch.6e72d500c21e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105846#discussion_r536933468
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgpod/default.nix b/pkgs/development/libraries/libgpod/default.nix
> @@ -15,7 +15,15 @@ stdenv.mkDerivation rec {
> [...]
> -  preConfigure = "configureFlagsArray=( --with-udev-dir=$out/lib/udev )";
> +  postPatch = ''
> +    # support libplist 2.2
> +    substituteInPlace configure.ac --replace 'libplist >= 1.0' 'libplist-2.0 >= 2.2'
> +  '';
> +
> +  preConfigure = ''
> +    configureFlagsArray=( --with-udev-dir=$out/lib/udev )

Putting this into `configureFlags` is usually nice. Using `$out` doesn't work there, but there's a way to do this in nix directly: `${placeholder "out"}`. This will generate a unique string and then replace it by the actual `$out` store path in the generated script.

I believe that this newer method is better because it it requires less POSIX shell knowledge.
