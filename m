From: "spikespaz" <spikespaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Mon, 12 Sep 2022 11:58:02 +0000
Message-ID: <176819.rc968323078@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc965424388@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc965424388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r968323078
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

Is there a reason not to:
```nix
  postInstall = let
    ldLibraryPath = lib.makeLibraryPath runtimeDependencies;
  in ''
    wrapProgram $out/bin/fastfetch --prefix LD_LIBRARY_PATH : "${ldLibraryPath}"
    wrapProgram $out/bin/flashfetch --prefix LD_LIBRARY_PATH : "${ldLibraryPath}"
  '';
```

Am I wrong to assume it is best practice to keep things as local as possible?
