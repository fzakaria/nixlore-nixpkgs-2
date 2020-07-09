From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS Blender OpenCL GPU acceleration?
Date: Thu, 09 Jul 2020 18:02:31 +0000
Message-ID: <92219.c656271006@nixpkgs.nixlore.dev>
In-Reply-To: <92219@nixpkgs.nixlore.dev>
References: <92219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92219#issuecomment-656271006
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danieldk For just OpenCL and HIP, the GitHub Actions build time is only around 2 hours. I'm not sure what you'd want to include as core libraries, but the 6 hour number does not yet get up to PyTorch or Tensorflow, so perhaps 6 hours is the right figure (things like MIOpen, rocBLAS, and rocFFT).

I like the idea of easing discoverability and making installation easier, so I would be happy if someone wanted to maintain derivations in nixpkgs that followed a `nixos-rocm` fork. I would not want to maintain `nixos-rocm` itself in nixpkgs, as ROCm changes so rapidly, it takes quite a long time for PRs to be merged into nixpkgs, and we just got this CI sorted out with cachix that is amazingly helpful 😀. So I think it makes sense to maintain infrastructure for the overlay independent from nixpkgs, but I agree that it would be a feather in NixOS's cap to make ROCm easily installable.
