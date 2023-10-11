From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] rocm-related: 5.4.X -> 5.7.0
Date: Wed, 11 Oct 2023 21:11:56 +0000
Message-ID: <258328.rc1355786595@nixpkgs.nixlore.dev>
In-Reply-To: <258328.rc1355355548@nixpkgs.nixlore.dev>
References: <258328@nixpkgs.nixlore.dev> <258328.rc1355355548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258328#discussion_r1355786595
X-GitHub-Login: Madouura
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

Is ``TMPDIR`` always guaranteed? I swear I remember someone telling me to use ``mktemp -d`` instead a while back on nixpkgs.
