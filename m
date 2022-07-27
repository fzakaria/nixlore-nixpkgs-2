From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: 0.7.0 -> 0.8.3
Date: Wed, 27 Jul 2022 18:07:35 +0000
Message-ID: <179449.rc931356624@nixpkgs.nixlore.dev>
In-Reply-To: <179449.patch.1a90756aa752@nixpkgs.nixlore.dev>
References: <179449@nixpkgs.nixlore.dev> <179449.patch.1a90756aa752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179449#discussion_r931356624
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -6,67 +6,55 @@
> [...]
>    buildPhase = ''
>      runHook preBuild
>      make $makeFlags ''${enableParallelBuilding:+-j$NIX_BUILD_CORES -l$NIX_BUILD_CORES}
>      runHook postBuild
>    '';
>  
> +  # tests require a separate go module
> +  # integration tests can be ran via ./test.nix in a nixos vm

can you add the test to passthru.tests ?
