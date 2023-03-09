From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.mmcv: init at 1.7.1
Date: Thu, 09 Mar 2023 09:21:28 +0000
Message-ID: <219815.rc1130703017@nixpkgs.nixlore.dev>
In-Reply-To: <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
References: <219815@nixpkgs.nixlore.dev> <219815.patch.53feaedd8b56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219815#discussion_r1130703017
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mmcv/default.nix b/pkgs/development/python-modules/mmcv/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  FORCE_CUDA = cudaSupport;
> +  TORCH_CUDA_ARCH_LIST = torch-cuda-arch-list;
> +  LDFLAGS = if cudaSupport then "-L${cudatoolkit.lib}/lib" else "";
> +
> +
> +  meta = with lib; {
> +    description = "MMCV is a foundational library for computer vision research";
> +    homepage = "https://github.com/open-mmlab/mmcv";

Allows tools (e.g., `nix-update`) to add the changelog to the commit message while updating.

```suggestion
    homepage = "https://github.com/open-mmlab/mmcv";
    changelog = "https://github.com/open-mmlab/mmcv/releases/tag/v${version}";
```
