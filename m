From: "9ary" <9ary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine-nine-standalone: init at 0.9
Date: Wed, 12 Apr 2023 06:10:10 +0000
Message-ID: <220853.rc1163664826@nixpkgs.nixlore.dev>
In-Reply-To: <220853.rc1163406924@nixpkgs.nixlore.dev>
References: <220853@nixpkgs.nixlore.dev> <220853.rc1163406924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220853#discussion_r1163664826
X-GitHub-Login: 9ary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/wine-nine-standalone/nine.nix b/pkgs/applications/emulators/wine-nine-standalone/nine.nix
> @@ -0,0 +1,56 @@
> [...]
> +    meson
> +    ninja
> +    (if stdenv.is32bit then wine else wine64)
> +  ];
> +  buildInputs = [ libGL libdrm mesa.driversdev xorg.libX11 ];
> +
> +  preConfigure = ''
> +    ./bootstrap.sh --distro nixos

The upstream bootstrap sources /etc/os-release to extract the ID string. This is where that value comes from. Since /etc/os-release isn't available in a build environment I sent a patch upstream to take a command line argument instead, so it could have been anything really.
https://github.com/iXit/wine-nine-standalone/pull/153
