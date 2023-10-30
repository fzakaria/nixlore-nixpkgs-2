From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Mon, 30 Oct 2023 06:30:26 +0000
Message-ID: <257760.rc1375723232@nixpkgs.nixlore.dev>
In-Reply-To: <257760.rc1367534853@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.rc1367534853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1375723232
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ll/llama-cpp/package.nix b/pkgs/by-name/ll/llama-cpp/package.nix
> @@ -0,0 +1,113 @@
> [...]
> +      cudaPackages.cudatoolkit.lib
> +      cudaPackages.cudatoolkit.out
> +    ] ++ lib.optionals (lib.versionOlder cudaPackages.cudatoolkit.version "11") [
> +      # for some reason some of the required libs are in the targets/x86_64-linux
> +      # directory; not sure why but this works around it
> +      "${cudaPackages.cudatoolkit}/targets/${stdenv.system}"
> +    ];
> +  };

I think we can avoid using symlinkJoin since upstream uses `FindCUDAToolkit`.
see more details https://github.com/NixOS/nixpkgs/pull/235226#discussion_r1329126600
