From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Thu, 06 Apr 2023 22:31:54 +0000
Message-ID: <222273.rc1160308996@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1160202071@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1160202071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1160308996
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,253 @@
> +{ lib
> +, buildPythonPackage
> +, python
> +, fetchpatch
> +, fetchFromGitHub
> +, addOpenGLRunpath
> +, cmake
> +, cudaPackages ? { }

> cudePackages.backendStdenv is accessed in preConfigure unconditional.

Ah, I forgot, I make it optionalString in the follow-up PR.

> Also cudaPackages exists in all-packages, so it always exists here.

Hmm, I think it was originally Fridh's idea that `cudaPackages` may not exist on some platforms, and this went into the manual. I wasn't sure I know everything about how the package set is put together, so I just eventually picked up this tradition. I'll be happy to drop it
