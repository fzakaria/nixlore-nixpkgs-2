From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 9.2 -> 9.3
Date: Thu, 29 Apr 2021 20:17:48 +0000
Message-ID: <116365.rc623369948@nixpkgs.nixlore.dev>
In-Reply-To: <116365.patch.090165d7c17f@nixpkgs.nixlore.dev>
References: <116365@nixpkgs.nixlore.dev> <116365.patch.090165d7c17f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116365#discussion_r623369948
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/singular/default.nix b/pkgs/applications/science/math/singular/default.nix
> @@ -1,57 +1,96 @@
> [...]
> +    # export-ignore" and "/doc/ export-ignore" so some directories are
> +    # not included in the tarball downloaded by fetchzip. setting
> +    # fetchSubmodules works around this by using fetchgit instead of
> +    # fetchzip.
> +    fetchSubmodules = true;
>    };
>  
> +  patches = [

All these patches and the `sed` line in `postPatch` are not nixos specific right? Are there corresponding upstream issues?
