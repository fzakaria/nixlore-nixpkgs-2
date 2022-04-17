From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Sun, 17 Apr 2022 08:48:56 +0000
Message-ID: <168748.rc851724453@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851666591@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851666591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851724453
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +23,50 @@
> [...]
> +  ];
> +
> +  # Used by autoPatchelfHook
> +  buildInputs = builtins.map lib.getLib [
> +    cc.cc # libstdc++
> +    zlib
> +    libcublas # may be null
> +  ] ++ lib.optionals useCudatoolkitRunfile [

No, the point is exactly that `libcublas` is _the redistributable alternative_ to run-file based `cudatoolkit`
