From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.nccl: 2.18.3-1 -> 2.18.5-1; add updateScript
Date: Mon, 28 Aug 2023 18:50:55 +0000
Message-ID: <251856.rc1307787022@nixpkgs.nixlore.dev>
In-Reply-To: <251856.patch.5a5d09552679@nixpkgs.nixlore.dev>
References: <251856@nixpkgs.nixlore.dev> <251856.patch.5a5d09552679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251856#discussion_r1307787022
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -63,6 +65,12 @@ backendStdenv.mkDerivation (finalAttrs: {
>  
>    env.NIX_CFLAGS_COMPILE = toString [ "-Wno-unused-function" ];
>  
> +  # Run the update script with: `nix-shell maintainers/scripts/update.nix --argstr package cudaPackages.nccl`
> +  passthru.updateScript = gitUpdater {
> +    inherit (finalAttrs) pname version;
> +    rev-prefix = "v";
> +  };

nice! hadn't seen this before!
