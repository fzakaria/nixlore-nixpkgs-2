From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nvidia_x11_vulkan_beta: 470.62.13 -> 515.49.14
Date: Wed, 24 Aug 2022 19:21:09 +0000
Message-ID: <188191.rc954211129@nixpkgs.nixlore.dev>
In-Reply-To: <188191.patch.27d72f5abb99@nixpkgs.nixlore.dev>
References: <188191@nixpkgs.nixlore.dev> <188191.patch.27d72f5abb99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188191#discussion_r954211129
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/nvidia-x11/default.nix b/pkgs/os-specific/linux/nvidia-x11/default.nix
> @@ -50,14 +52,16 @@ rec {
> [...]
> +    sha256_64bit = "sha256-xNaqTeIfYQIdCxo841rQ87RQc+br5OhP6K12o4V3I18=";
> +    openSha256 = "sha256-4KvOOAR0RQkHTFJkkG32y6uOSHB85Lh6PyVSgRjU1l4=";
> +    settingsSha256 = "sha256-kBELMJCIWD9peZba14wfCoxsi3UXO3ehFYcVh4nvzVg=";
> +    persistencedSha256 = "sha256-P8oT7g944HvNk2Ot/0T0sJM7dZs+e0d+KwbwRrmsuDY=";
>      url = "https://developer.nvidia.com/vulkan-beta-${lib.concatStrings (lib.splitString "." version)}-linux";
> -    broken = kernel.kernelAtLeast "5.17";
> +
> +    broken = kernelModVersion == "5.4" && kernel.isHardened;

looks like this can't be found:
```
error: undefined variable 'kernelModVersion'

       at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/ofborg-evaluator-0/pkgs/os-specific/linux/nvidia-x11/default.nix:34:18:

           33|
           34|     brokenOpen = kernelModVersion == "5.4" && kernel.isHardened;
             |                  ^
           35|   };
```
