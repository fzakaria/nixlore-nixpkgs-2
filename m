From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "cmake: only set output paths with multiple outputs"
Date: Sun, 05 Jul 2020 06:42:09 +0000
Message-ID: <92298.c653849250@nixpkgs.nixlore.dev>
In-Reply-To: <92298@nixpkgs.nixlore.dev>
References: <92298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92298#issuecomment-653849250
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another case that got broken:
```
CMake Warning at /nix/store/5ml1nh1zd6c2z5zqwnj0h43cyxfqffrg-opencv-4.3.0/lib/cmake/opencv4/OpenCVConfig.cmake:116 (message):
  OpenCV: Include directory doesn't exist: '//include/opencv4'.  OpenCV
```
overall I expect it will be best if such larger multi-output changes get their own branch and Hydra jobset, as apparently it might be hard to stabilize that quickly.
