From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: multiple outputs for redistributables
Date: Tue, 18 Jul 2023 20:57:52 +0000
Message-ID: <240498.rc1267299550@nixpkgs.nixlore.dev>
In-Reply-To: <240498.rc1266037092@nixpkgs.nixlore.dev>
References: <240498@nixpkgs.nixlore.dev> <240498.rc1266037092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240498#discussion_r1267299550
X-GitHub-Login: ConnorBaker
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

The multi-processing is done mostly to speed up the archive downloading and unpacking. I had it take something like 30m+ the first time I ran it sequentially due to all the downloading and unpacking that ran in serial.

Thankfully, most of the work being done in this script is either handled by Nix (downloading / unpacking archives) or the OS (all the Path utilities).

On subsequent runs, once everything has been downloaded and unpacked, there's no real need for the multiprocessing.

Would you prefer I instead limit the multi-processing to the Nix portion, so only the fetching and unarchiving is done in parallel?
