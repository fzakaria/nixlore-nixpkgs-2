From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ollama: 0.0.17 -> 0.1.7
Date: Fri, 20 Oct 2023 22:48:43 +0000
Message-ID: <257760.rc1367534853@nixpkgs.nixlore.dev>
In-Reply-To: <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
References: <257760@nixpkgs.nixlore.dev> <257760.patch.ff77d3c40992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257760#discussion_r1367534853
X-GitHub-Login: pbsds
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

If i remember correctly, there is a push to move from cudatoolkit to cuda-redist. (for reference: `https://github.com/NixOS/nixpkgs/issues/232501`).

Not a blocker IMO
