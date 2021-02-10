From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfpgaloader: init at 0.2.1
Date: Wed, 10 Feb 2021 19:23:36 +0000
Message-ID: <112618.rc574010625@nixpkgs.nixlore.dev>
In-Reply-To: <112618.rc573576316@nixpkgs.nixlore.dev>
References: <112618@nixpkgs.nixlore.dev> <112618.rc573576316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112618#discussion_r574010625
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/openfpgaloader/default.nix b/pkgs/development/tools/misc/openfpgaloader/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    sha256 = "0j87mlghbanh6c7lrxv0x3p6zgd0wrkcs9b8jf6ifh7b3ivcfg82";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkg-config ];
> +
> +  buildInputs = [
> +    libftdi1
> +    udev

This causes ofborg failures: `libudev` is an alias of `udev`, and apparently ofborg wants me to use the non-alias. I originally sent this PR with `libudev`, but CI failed and chided me for using an alias, so I switched to `udev` *shrug*
