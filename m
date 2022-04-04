From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Mon, 04 Apr 2022 06:36:10 +0000
Message-ID: <167016.rc841405392@nixpkgs.nixlore.dev>
In-Reply-To: <167016.rc841295348@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.rc841295348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841405392
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cuda-packages.nix b/pkgs/top-level/cuda-packages.nix
> @@ -0,0 +1,142 @@
> [...]
> +    };
> +  };
> +
> +  cudnnVersionForCuda = {
> +    "10.0" = "7.4.2";
> +    "10.1" = "7.6.3";
> +    "10.2" = "7.6.5";
> +  }.${cudaVersion} or "8.1.1";

I'm changing now how we handle cudnn so we can have multiple versions for any toolkit
