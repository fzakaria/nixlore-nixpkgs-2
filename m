From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/21]_rocm-related:_5.4.0_=E2=86=92_5.4.1_&_various?= =?utf-8?q?_fixes/changes?=
Date: Fri, 16 Dec 2022 19:47:37 +0000
Message-ID: <206421.rc1051102839@nixpkgs.nixlore.dev>
In-Reply-To: <206421.rc1050993789@nixpkgs.nixlore.dev>
References: <206421@nixpkgs.nixlore.dev> <206421.rc1050993789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206421#discussion_r1051102839
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/rocclr/default.nix b/pkgs/development/libraries/rocclr/default.nix
> @@ -16,28 +15,11 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
> -    # Enable support for gfx8 again
> -    # See the upstream issue: https://github.com/RadeonOpenCompute/ROCm/issues/1659
> -    # And the arch patch: https://github.com/rocm-arch/rocm-arch/pull/742
> -    (fetchpatch {
> -      url = "https://raw.githubusercontent.com/John-Gee/rocm-arch/d6812d308fee3caf2b6bb01b4d19fe03a6a0e3bd/rocm-opencl-runtime/enable-gfx800.patch";
> -      hash = "sha256-59jFDIIsTTZcNns9RyMVWPRUggn/bSlAGrky4quu8B4=";
> -    })
> -  ];

Thank you for catching this @Flakebi! I think it's okay (and very user friendly) to keep this patch by default since it just stops the code from [refusing](https://github.com/ROCm-Developer-Tools/ROCclr/blob/fcea5de094ef31525970b207d8e4e0e31de9610e/device/device.hpp#L1363) to run; it doesn't affect functionality on supported hardware.
