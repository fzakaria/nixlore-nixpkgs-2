From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] cudaPackages: support multiple platforms
Date: Mon, 06 Nov 2023 18:26:05 +0000
Message-ID: <256324.rc1383785843@nixpkgs.nixlore.dev>
In-Reply-To: <256324.rc1376491970@nixpkgs.nixlore.dev>
References: <256324@nixpkgs.nixlore.dev> <256324.rc1376491970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256324#discussion_r1383785843
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cuda-modules/backendStdenv.nix b/pkgs/development/cuda-modules/backendStdenv.nix
> @@ -0,0 +1,43 @@
> [...]
> +  gccMajorVersion = nvccCompatibilities.${cudaVersion}.gccMaxMajorVersion;
> +  # We use buildPackages (= pkgsBuildHost) because we look for a gcc that
> +  # runs on our build platform, and that produces executables for the host
> +  # platform (= platform on which we deploy and run the downstream packages).
> +  # The target platform of buildPackages.gcc is our host platform, so its
> +  # .lib output should be the libstdc++ we want to be writing in the runpaths
> +  # Cf. https://github.com/NixOS/nixpkgs/pull/225661#discussion_r1164564576
> +  nixpkgsCompatibleLibstdcxx = buildPackages.gcc.cc.lib;

Closed by https://github.com/NixOS/nixpkgs/pull/264599
