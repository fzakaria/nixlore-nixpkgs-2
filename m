From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.torch-bin, python3Packages.torchvision-bin, python3Packages.torchaudio-bin: update cuda 11.6 -> 11.7
Date: Wed, 08 Feb 2023 09:32:28 +0000
Message-ID: <215091.rc1099874257@nixpkgs.nixlore.dev>
In-Reply-To: <215091.rc1099867622@nixpkgs.nixlore.dev>
References: <215091@nixpkgs.nixlore.dev> <215091.rc1099867622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215091#discussion_r1099874257
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/torchvision/prefetch.sh b/pkgs/development/python-modules/torchvision/prefetch.sh
> @@ -5,7 +5,7 @@ set -eou pipefail
>  
>  version=$1
>  
> -linux_cuda_version="cu116"

From what I have seen, the `-bin` derivations only download the appropriate binaries from torch website.
Those binaries come bundled with their own version of cuda, which does not need to be the same as the one on the system.
Hence, it should not be linked to the `cudaPackages.cudaVersion` and we don't need to use `autoPatchelfHook`.

As for which version of cuda to choose (the `cu117` in `prefetch.sh`), it is the one that torch ships by default with the latest version of each package.
https://pytorch.org/get-started/locally
i.e., the cuda version that leads to the canonical install command:
```sh
pip3 install torch torchvision torchaudio
```
