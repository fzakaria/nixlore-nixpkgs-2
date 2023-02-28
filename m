From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Tue, 28 Feb 2023 01:00:49 +0000
Message-ID: <218265.rc1119468310@nixpkgs.nixlore.dev>
In-Reply-To: <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.patch.ac64f07f9c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1119468310
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -50,12 +59,6 @@ let
>        (gpu: gpu.archName)
>        supportedGpus;
>  
> -  # cudaArchNames :: List String
> -  # NOTE: It's important that we don't rely on builtins.attrNames cudaArchNameToVersions here;
> -  #   otherwise, we'll get the names sorted in alphabetical order. The JSON array we read them
> -  #   from is already sorted, so we'll preserve that order here.
> -  cudaArchNames = lists.unique (lists.map (gpu: gpu.archName) supportedGpus);

Dropped, but can be recovered as `formatCapabilities supportedCapabilities`
