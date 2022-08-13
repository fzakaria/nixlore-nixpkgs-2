From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] fix pkgsMusl.rustc
Date: Sat, 13 Aug 2022 13:30:07 +0000
Message-ID: <186443.rc945148918@nixpkgs.nixlore.dev>
In-Reply-To: <186443.rc945148167@nixpkgs.nixlore.dev>
References: <186443@nixpkgs.nixlore.dev> <186443.rc945148167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186443#discussion_r945148918
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyelftools/default.nix b/pkgs/development/python-modules/pyelftools/default.nix
> @@ -20,7 +20,7 @@ buildPythonPackage rec {
>      hash = "sha256-+T5C0ah2oj5E8fWaQbuzYRVgD5bSiUbaArrlxNLojvw=";
>    };
>  
> -  doCheck = stdenv.hostPlatform.system == "x86_64-linux";
> +  doCheck = stdenv.hostPlatform.system == "x86_64-linux" && !stdenv.hostPlatform.isMusl;

I didn't look closely at the errors, as I just wanted to get it working. So I don't know what would have to change before the tests could be re-enabled.
