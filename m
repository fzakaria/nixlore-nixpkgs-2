From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Thu, 12 Oct 2023 05:13:14 +0000
Message-ID: <258328.rc1356064633@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1355355548@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1355355548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1356064633
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -170,70 +81,86 @@ buildPythonPackage {
> [...]
> -    export CC="${backendStdenv.cc}/bin/cc";
> -    export CXX="${backendStdenv.cc}/bin/c++";
> +    export CC=${cudaPackages.backendStdenv.cc}/bin/cc;
> +    export CXX=${cudaPackages.backendStdenv.cc}/bin/c++;
>  
>      # Upstream's setup.py tries to write cache somewhere in ~/
> -    export HOME=$TMPDIR
> +    export HOME=$(mktemp -d)

TMPDIR is documented at https://nixos.org/manual/nix/stable/language/derivations
(but otherwise I'm just passing by)
