From: "rehno-lindeque" <rehno-lindeque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pytorch-bin: 1.10.0 -> 1.11.0
Date: Sat, 19 Mar 2022 05:30:43 +0000
Message-ID: <164712.rc830442833@nixpkgs.nixlore.dev>
In-Reply-To: <164712.rc830404133@nixpkgs.nixlore.dev>
References: <164712@nixpkgs.nixlore.dev> <164712.rc830404133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164712#discussion_r830442833
X-GitHub-Login: rehno-lindeque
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

Thanks cuda that is passed in should probably be 11.3 by default then.

My take that 10.2.0 is the minimum was based on a CMake error I got, but I haven't properly investigated if that's truly the lower bound. I just know < 10.2.0 definitely doesn't work
```
-- Found CUDA: /nix/store/rclmj9izhxwhgwrgjk97mka3ndm4bzyn-cudatoolkit-10.1.243 (found version "10.1") 
-- Caffe2: CUDA detected: 10.1
-- Caffe2: CUDA nvcc is: /nix/store/rclmj9izhxwhgwrgjk97mka3ndm4bzyn-cudatoolkit-10.1.243/bin/nvcc
-- Caffe2: CUDA toolkit directory: /nix/store/rclmj9izhxwhgwrgjk97mka3ndm4bzyn-cudatoolkit-10.1.243
CMake Error at cmake/public/cuda.cmake:42 (message):
  PyTorch requires CUDA 10.2 or above.
Call Stack (most recent call first):
  cmake/Dependencies.cmake:1191 (include)
  CMakeLists.txt:653 (include)
```
(Btw this check doesn't trigger against cudnn_cudatoolkit which is currently has cudatoolkit 10.1.0 - I'm looking at fixing via https://github.com/NixOS/nixpkgs/pull/164820)
