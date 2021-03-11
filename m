From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudnnPackages: Remove statically linked .a files.
Date: Thu, 11 Mar 2021 00:00:56 +0000
Message-ID: <115768.rc591967953@nixpkgs.nixlore.dev>
In-Reply-To: <115768.rc591803685@nixpkgs.nixlore.dev>
References: <115768@nixpkgs.nixlore.dev> <115768.rc591803685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115768#discussion_r591967953
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/cudnn/generic.nix b/pkgs/development/libraries/science/math/cudnn/generic.nix
> @@ -35,6 +45,10 @@ stdenv.mkDerivation {
>      mkdir -p $out
>      cp -a include $out/include
>      cp -a lib64 $out/lib64
> +  '' + lib.optionalString removeStatic ''
> +    rm -f $out/lib64/*.a

I disagree with this.

It is slightly more robust not to have `rm` fail if there happens to be a cudnn that doesn't ship with `.a` files.
