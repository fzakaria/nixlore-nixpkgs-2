From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 12:35:13 +0000
Message-ID: <168748.rc851246667@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851118025@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851118025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851246667
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -17,44 +22,48 @@
> [...]
> +  ];
> +
> +  # Used by autoPatchelfHook
> +  buildInputs = builtins.map lib.getLib [
> +    cc.cc # libstdc++
> +    libcublas
> +    zlib
> +  ];

I'd much rather add a record in release notes for 22.05 and keep things clean. Those who have out-of-tree overrides would get "called with unexpected arguments" error once and update
