From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `opencv4` and `scipy` cause `glibc` version conflicts with `cudaSupport`
Date: Sun, 01 Oct 2023 15:18:09 +0000
Message-ID: <258327.c1742112839@nixpkgs.nixlore.dev>
In-Reply-To: <258327@nixpkgs.nixlore.dev>
References: <258327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258327#issuecomment-1742112839
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As per https://github.com/NixOS/nixpkgs/issues/226165#issuecomment-1742111456, maybe you start seeing if it might suffice to use `cudaPackages.stdenv` instead of https://github.com/NixOS/nixpkgs/blob/f8387ffc769bd79dc220e9da40a0ca985b0d463b/pkgs/development/libraries/opencv/4.x.nix#L263

> `python -c "import cv2; import scipy.fft" # Boom!`

...awesome, I think we should add this to `passthru.tests` (note this doesn't require gpu access)
