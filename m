From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages.cudnn: migrate to redist cuda, fix missing zlib
Date: Fri, 15 Apr 2022 14:30:23 +0000
Message-ID: <168748.rc851301715@nixpkgs.nixlore.dev>
In-Reply-To: <168748.rc851118025@nixpkgs.nixlore.dev>
References: <168748@nixpkgs.nixlore.dev> <168748.rc851118025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168748#discussion_r851301715
X-GitHub-Login: FRidh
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

> Are these versions still being supported once 22.05 is released? 

We still package them so I suppose so?
