From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: overhaul of how we package cuda packages
Date: Sun, 03 Apr 2022 23:41:23 +0000
Message-ID: <167016.rc841295348@nixpkgs.nixlore.dev>
In-Reply-To: <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
References: <167016@nixpkgs.nixlore.dev> <167016.patch.ab8a7444ba06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167016#discussion_r841295348
X-GitHub-Login: samuela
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

It looks like this only means that one cudnn version is supported for each cudatoolkit version, or now `cudaPackages` set I suppose?
