From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pytorch: migrate to cudaPackages
Date: Fri, 22 Apr 2022 01:56:07 +0000
Message-ID: <168745.rc855709611@nixpkgs.nixlore.dev>
In-Reply-To: <168745.rc855698482@nixpkgs.nixlore.dev>
References: <168745@nixpkgs.nixlore.dev> <168745.rc855698482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168745#discussion_r855709611
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/magma/default.nix b/pkgs/development/libraries/science/math/magma/default.nix
> @@ -72,5 +72,8 @@ in stdenv.mkDerivation {
>      maintainers = with maintainers; [ tbenst ];
>    };
>  
> -  passthru.cudatoolkit = cudatoolkit;
> +  passthru = {
> +    # TODO: leave just cudaPackages

- Wasn't sure if someone relies on this passthru
- I was actually considering whether we should passthru our symlinkJoin under this name? I thought about reusing it for torchvision and torchaudio. Again, we can change this later
