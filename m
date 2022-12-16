From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openmm: build fails with `enableCuda = true`
Date: Fri, 16 Dec 2022 12:45:53 +0000
Message-ID: <206377.c1354712134@nixpkgs.nixlore.dev>
In-Reply-To: <206377@nixpkgs.nixlore.dev>
References: <206377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/206377#issuecomment-1354712134
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've played around a little bit and couldn't get it working. The problems is that the CUDA drivers are available at runtime in `/run/opengl-drivers/lib/libcuda.so.1` but not in the cudatoolkit. I've symlinked `libcuda.so.1 -> libcuda.so` and then the library is found but CUDA is not running properly in the sandbox (`failed to initialize`). I've looked around somewhat and neither Torch, nor Tensorflow, nor Numba, ... have CUDA tests running in their respective expressions. I would assume for exactly this reasons. I suggest to just disable the CUDA tests and have them running for CPU only.
