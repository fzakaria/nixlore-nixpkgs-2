From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Sat, 19 Mar 2022 08:26:42 +0000
Message-ID: <164712.rc830457431@nixpkgs.nixlore.dev>
In-Reply-To: <164712.rc830404133@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.rc830404133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r830457431
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -30,8 +30,7 @@
>    isPy3k, pythonOlder }:
>  
>  # assert that everything needed for cuda is present and that the correct cuda versions are used
> -assert !cudaSupport || (let majorIs = lib.versions.major cudatoolkit.version;
> -                        in majorIs == "9" || majorIs == "10" || majorIs == "11");
> +assert !cudaSupport || lib.versionAtLeast cudatoolkit.version "10.2.0";

To unblock you on the CUDA/cuDNN issue as quickly as possible, I would suggest just overriding with the specific versions you need here

https://github.com/NixOS/nixpkgs/blob/83e8ce412b4c7561b28acc924bd46a4bd08c2351/pkgs/top-level/python-packages.nix#L8312-L8314

a la

https://github.com/NixOS/nixpkgs/blob/83e8ce412b4c7561b28acc924bd46a4bd08c2351/pkgs/top-level/python-packages.nix#L4203-L4215

There's no need to rely too heavily on the `cudatoolkit` and `cudnn` aliases if they aren't currently pointing to the versions that you need. I see no issue in using more specific versions if that's what you need.

If you'd like to avoid being too picky about versions you can always use `cudatoolkit_11` and `cudnn_8_3_cudatoolkit_11`. Another options is `cudatoolkit`  (= cudatoolkit_10 = CUDA v10.2) and `cudnn_8_3_cudatoolkit_10`)
