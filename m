From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] pynitrokey: 0.4.9 -> 0.4.26
Date: Thu, 04 Aug 2022 08:32:32 +0000
Message-ID: <183099.rc937503179@nixpkgs.nixlore.dev>
In-Reply-To: <183099.rc937152865@nixpkgs.nixlore.dev>
References: <183099@nixpkgs.nixlore.dev> <183099.rc937152865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183099#discussion_r937503179
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusbsio/default.nix b/pkgs/development/libraries/libusbsio/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [
> +    libusb
> +    systemdMinimal.dev # libudev
> +  ];
> +
> +  installPhase = ''
> +    runHook preInstall
> +    install -D bin/${binDirPrefix}$(uname -m)/libusbsio.${libSuffix} $out/lib/libusbsio.${libSuffix}

The makefile uses `uname -m` to determine the directory, so I think it should be used to get the same path that the build uses. Or is there a nixpkgs function/constant that returns this?
