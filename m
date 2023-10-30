From: "zopieux" <zopieux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Mon, 30 Oct 2023 08:48:24 +0000
Message-ID: <257760.rc1375863013@nixpkgs.nixlore.dev>
In-Reply-To: <257760.rc1367534853@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.rc1367534853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1375863013
X-GitHub-Login: zopieux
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

Are you sure? As of 0.1.4 there was definitely the issue that a `lib` only path would be lookup up in the `out` path and fail (or the other way around, don't remember). I don't believe upstream switched their CMake setup in the meantime.
