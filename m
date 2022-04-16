From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages.cudnn: use libcublas if available
Date: Sat, 16 Apr 2022 05:58:50 +0000
Message-ID: <168755.rc851590976@nixpkgs.nixlore.dev>
In-Reply-To: <168755.rc851498501@nixpkgs.nixlore.dev>
References: <168755@nixpkgs.nixlore.dev> <168755.rc851498501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168755#discussion_r851590976
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -35,7 +40,19 @@ in stdenv.mkDerivation {
>      inherit url hash sha256;
>    };
>  
> -  nativeBuildInputs = [ addOpenGLRunpath ];
> +  nativeBuildInputs = [
> +    autoAddOpenGLRunpathHook

Yes I created it in the redist packages PR.
