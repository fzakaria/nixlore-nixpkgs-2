From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/10]_rocm_and_hip:_4.3.1_=E2=86=92_4.5.2?=
Date: Wed, 22 Dec 2021 12:45:27 +0000
Message-ID: <150767.c999550559@nixpkgs.nixlore.dev>
In-Reply-To: <150767@nixpkgs.nixlore.dev>
References: <150767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150767#issuecomment-999550559
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for testing and digging into this, the `HIP_LIB_PATH` is indeed wrong!

I previously tested hip with having `hip` in `nativeBuildInputs` in a `shell.nix` and that also added the `hip/lib` path to `NIX_LDFLAGS`, so I didn’t encounter this error in my testing.
I now tried again without hip in the build inputs and it works after removing the `HIP_LIB_PATH` replacement (which makes `HIP_LIB_PATH` default to `$HIP_ROCCLR_HOME/lib`, which is the correct path).
