From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastfetch: init at 1.5.6
Date: Thu, 08 Sep 2022 15:32:37 +0000
Message-ID: <176819.rc966118460@nixpkgs.nixlore.dev>
In-Reply-To: <176819.rc965424388@nixpkgs.nixlore.dev>
References: <176819@nixpkgs.nixlore.dev> <176819.rc965424388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176819#discussion_r966118460
X-GitHub-Login: IvarWithoutBones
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

Because in the wrapper we create below it already state the name of environment variable. We end up setting `LD_LIBRARY_PATH (bash) = LD_LIBRARY_PATH (nix)`, which doesn't communicate the difference between the two very well.

It not being an option will always be the case since its just an internal variable used for the build, not something meant to be overwritten. For nix variables camelCase is the convention, I dont think this should be an exception to that.

This is a bit subjective though, it being named `LD_LIBRARY_PATH` isn't really a blocker for this PR. Just a suggestion.
