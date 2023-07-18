From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 20:41:57 +0000
Message-ID: <240498.rc1267286831@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266024432@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266024432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267286831
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +    """
> +    return (
> +        entry
> +        for entry in chain(
> +            *(path.rglob("*" + suffix) for suffix in {".so", ".so.*", ".dylib", ".dll"})
> +        )
> +        if entry.is_file()
> +    )

See https://github.com/ConnorBaker/cuda-redist-find-features/commit/371e11a0e10335a3ffd17e109353b40a3903d150
