From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.unrpa: specify passthru.optional-dependencies
Date: Thu, 09 Mar 2023 15:18:26 +0000
Message-ID: <219709.rc1131184019@nixpkgs.nixlore.dev>
In-Reply-To: <219709.rc1125741718@nixpkgs.nixlore.dev>
References: <219709@nixpkgs.nixlore.dev> <219709.rc1125741718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219709#discussion_r1131184019
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unrpa/default.nix b/pkgs/development/python-modules/unrpa/default.nix
> @@ -1,22 +1,34 @@
> [...]
>    src = fetchPypi {
>      inherit pname version;
>      sha256 = "0yl4qdwp3in170ks98qnldqz3r2iyzil5g1775ccg98qkh95s724";
>    };
>  
> -  propagatedBuildInputs = [ uncompyle6 ];
> +  passthru.optional-dependencies = {
> +    ZiX = [ uncompyle6 ];

as far as I know we don't use it anywhere other than nix code, so an eval should catch everything in tree
