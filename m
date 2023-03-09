From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] magma: fix #220343 and separate CUDA build/run-time dependencies
Date: Thu, 09 Mar 2023 20:36:56 +0000
Message-ID: <220366.rc1131564381@nixpkgs.nixlore.dev>
In-Reply-To: <220366.patch.dcbb5ed9026f@nixpkgs.nixlore.dev>
References: <220366@nixpkgs.nixlore.dev> <220366.patch.dcbb5ed9026f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220366#discussion_r1131564381
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/generic.nix b/pkgs/development/libraries/science/math/magma/generic.nix
> @@ -80,27 +80,32 @@ let
>    cudaArchitecturesString = strings.concatStringsSep ";" cudaArchitectures;
>    minArch =
>      let
> -      minArch' = builtins.head (builtins.sort builtins.lessThan cudaArchitectures);
> +      minArch' = builtins.head (builtins.sort strings.versionOlder cudaArchitectures);
>      in
> -    # If this fails some day, something must've changed and we should re-validate our assumptions
> -    assert builtins.stringLength minArch' == 2;

why was this removed?
