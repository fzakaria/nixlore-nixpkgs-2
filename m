From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] frei0r: 1.7.0 -> 1.8.0, and fix/add cudaSupport
Date: Mon, 17 Apr 2023 16:12:50 +0000
Message-ID: <226666.rc1168973380@nixpkgs.nixlore.dev>
In-Reply-To: <226666.patch.32c0ee74f171@nixpkgs.nixlore.dev>
References: <226666@nixpkgs.nixlore.dev> <226666.patch.32c0ee74f171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226666#discussion_r1168973380
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/frei0r/default.nix b/pkgs/development/libraries/frei0r/default.nix
> @@ -1,26 +1,16 @@
> [...]
> -      url = "https://github.com/dyne/frei0r/commit/c0c8eed79fc8abe6c9881a53d7391efb526a3064.patch";
> -      sha256 = "sha256-qxUAui4EEBEj8M/SoyMUkj//KegMTTT6FTBDC/Chxz4=";
> -    })
> -  ];
> -
>    nativeBuildInputs = [ cmake pkg-config ];
> -  buildInputs = [ cairo opencv pcre ];
> +  buildInputs = [ cairo opencv pcre (lib.optionals cudaSupport [ cudaPackages.cudatoolkit ]) ];

I'd ask that we do this using the redist cuda packages (`cuda_cudart`, ...) but `opencv` currently uses `cudatoolkit` anyway, and maybe we should prepare the setup hooks for `FindCUDAToolkit.cmake` first
