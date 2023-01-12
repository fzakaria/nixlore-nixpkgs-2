From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] fuse: split outputs and clean up
Date: Thu, 12 Jan 2023 15:52:15 +0000
Message-ID: <209128.rc1068296412@nixpkgs.nixlore.dev>
In-Reply-To: <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
References: <209128@nixpkgs.nixlore.dev> <209128.patch.32ddebd1e382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209128#discussion_r1068296412
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/fuse/common.nix b/pkgs/os-specific/linux/fuse/common.nix
> @@ -43,50 +44,73 @@ in stdenv.mkDerivation rec {
> [...]
> +    ./makeconf.sh
> +  '';
>  
>    checkInputs = [ which ] ++ (with python3Packages; [ python pytest ]);
>  
>    checkPhase = ''
>      python3 -m pytest test/
>    '';

Please use pytestCheckHook
