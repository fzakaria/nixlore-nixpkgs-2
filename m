From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Thu, 08 Sep 2022 03:16:28 +0000
Message-ID: <176819.rc965463977@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc965424388@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc965424388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r965463977
X-GitHub-Login: spikespaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fastfetch/default.nix b/pkgs/tools/misc/fastfetch/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    ++ lib.optionals (enableXFCE) [ xfce.xfconf ];
> +
> +  buildInputs =
> +    runtimeDependencies
> +    ++ lib.optionals (enableOpenCLModule) [ opencl-headers ]
> +    ++ lib.optionals (enableX11) [ xorg.libX11 ];
> +
> +  LD_LIBRARY_PATH = lib.makeLibraryPath runtimeDependencies;

> I'd rename this to something like `libraryPath`, the `makeWrapper` below ends up being a bit weird to read now i think

Why? If `LD_LIBRARY_PATH` is the name of an environment variable commonly used for build tools, why change it? I think that the UPPERCASE makes variables like this more clear; it tells me that this is not an option. Just curious.
