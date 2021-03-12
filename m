From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radvd: Fix ar not found when cross-compiling
Date: Fri, 12 Mar 2021 09:02:18 +0000
Message-ID: <116023.rc593011953@nixpkgs.nixlore.dev>
In-Reply-To: <116023.rc593004130@nixpkgs.nixlore.dev>
References: <116023@nixpkgs.nixlore.dev> <116023.rc593004130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116023#discussion_r593011953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/radvd/default.nix b/pkgs/tools/networking/radvd/default.nix
> @@ -12,6 +12,11 @@ stdenv.mkDerivation rec {
>    nativeBuildInputs = [ pkg-config bison flex check ];
>    buildInputs = [ libdaemon ];
>  
> +  # Take AR from the environment, workaround for cross-compiling
> +  preBuild = ''
> +    makeFlags+=("AR=$AR")
> +  '';

The canonical way is:
```suggestion
  makeFlags = [
    "AR=${stdenv.cc.targetPrefix}ar"
  ];
```
