From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 00:16:33 +0000
Message-ID: <240498.rc1266037092@nixpkgs.nixlore.dev>
In-Reply-To: <240498.r1533850679@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.r1533850679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1266037092
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py b/pkgs/development/compilers/cudatoolkit/redist/find_outputs/find_outputs/outputs.py
> @@ -0,0 +1,311 @@
> [...]
> +def process_manifest(
> +    manifest: dict[str, manifest.Package],
> +) -> dict[str, Package]:
> +    """
> +    Processes a manifest to predict the outputs of each package.
> +    """
> +    with multiprocessing.Pool() as pool:
> +        return dict(pool.starmap(process_package, manifest.items(), chunksize=1))

Is dealing with multiprocessing really necessary here? How long does this script take running serially? (I have had nothing but headaches dealing with concurrency in python)
