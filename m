From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frei0r-plugins: 1.6.1 -> 1.7.0
Date: Wed, 01 Sep 2021 20:49:34 +0000
Message-ID: <136395.rc700563780@nixpkgs.nixlore.dev>
In-Reply-To: <136395.patch.ebda1da2cf4d@nixpkgs.nixlore.dev>
References: <136395@nixpkgs.nixlore.dev> <136395.patch.ebda1da2cf4d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136395#discussion_r700563780
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
> @@ -1,16 +1,26 @@
> [...]
>  
> -  nativeBuildInputs = [ autoconf pkg-config ];
> -  buildInputs = [ cairo opencv ];
> +  # A PR to add support for OpenCV 4 was merged in May 2020. This
> +  # patch can be removed when a release beyond 1.7.0 is issued.
> +  patches = [
> +    (fetchpatch {
> +      name = "OpenCV4_Support";

Trivial, but I'd suggest `opencv4-support.patch`.
