From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] cudaPackages: point nvcc at a compatible -ccbin
Date: Sat, 04 Mar 2023 11:36:12 +0000
Message-ID: <218265.rc1125446456@nixpkgs.nixlore.dev>
In-Reply-To: <218265.rc1125238015@nixpkgs.nixlore.dev>
References: <218265@nixpkgs.nixlore.dev> <218265.rc1125238015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218265#discussion_r1125446456
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/nccl/default.nix b/pkgs/development/libraries/science/math/nccl/default.nix
> @@ -17,16 +25,29 @@ stdenv.mkDerivation rec {
>  
>    outputs = [ "out" "dev" ];
>  
> -  nativeBuildInputs = [ which addOpenGLRunpath ];
> +  nativeBuildInputs = [
> +    which
> +    addOpenGLRunpath

`autoAddOpenGLRunpathHook` should work, but we better test
