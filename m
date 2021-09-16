From: "sheepforce" <sheepforce@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyscf: backport of h5py fixes
Date: Thu, 16 Sep 2021 13:20:11 +0000
Message-ID: <138130.rc710110731@nixpkgs.nixlore.dev>
In-Reply-To: <138130.rc710082167@nixpkgs.nixlore.dev>
References: <138130@nixpkgs.nixlore.dev> <138130.rc710082167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138130#discussion_r710110731
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyscf/default.nix b/pkgs/development/python-modules/pyscf/default.nix
> @@ -13,6 +13,10 @@ buildPythonPackage rec {
>      sha256  = "0xbwkjxxysfpqz72qn6n4a0zr2h6sprbcal8j7kzymh7swjy117w";
>    };
>  
> +  # Backport from the 2.0.0 alpha releases of PySCF.
> +  # H5Py > 3.3 deprecates the file modes, that PySCF sets.
> +  patches = [ ./h5py.patch ];

Yes, there is [this one](https://github.com/pyscf/pyscf/commit/967f7cf39ab8d273fb6bae6d43b1609c14ef4b39). But it is a merge commit and touches many other files. I haven't found anything how to get a patch from GitHub for just one file from a larger commit diff.
