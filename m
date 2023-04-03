From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.torch: 1.13.1 -> 2.0.0
Date: Mon, 03 Apr 2023 23:07:57 +0000
Message-ID: <222273.rc1156530920@nixpkgs.nixlore.dev>
In-Reply-To: <222273.rc1156504353@nixpkgs.nixlore.dev>
References: <222273@nixpkgs.nixlore.dev> <222273.rc1156504353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222273#discussion_r1156530920
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/openai-triton/default.nix b/pkgs/development/python-modules/openai-triton/default.nix
> @@ -0,0 +1,242 @@
> [...]
> +}:
> +
> +let
> +  pname = "triton";
> +  version = "2.0.0";
> +
> +  inherit (cudaPackages) cuda_cudart backendStdenv;
> +  ptxas = "${pkgsTargetTarget.cudaPackages.cuda_nvcc}/bin/ptxas";

(normally we'd just put the dependencies in buildInputs/nativeBuildInputs and nixpkgs magic would work out which package set to take the actual derivation from)
