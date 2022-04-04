From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 13:07:11 +0000
Message-ID: <167016.rc841717032@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841717032
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/release-cuda.nix b/pkgs/top-level/release-cuda.nix
> @@ -0,0 +1,55 @@
> [...]
> +    Test CUDA packages.
> +
> +    This release file will not be tested on hydra.nixos.org
> +    because it requires unfree software.
> +
> +    Test for example like this:
> +
> +        $ hydra-eval-jobs pkgs/top-level/release-cuda.nix --option restrict-eval false -I foo=. --arg nixpkgs '{ outPath = ./.; revCount = 0; shortRev = "aabbcc"; }'

@samuela @SomeoneSerge could you run this also inside a say `$ nix shell hydra`. Basically, the supported cudnn versions need to be fixed and I'm going to need a bit of help there. Likely the download urls are incorrect there as well.
