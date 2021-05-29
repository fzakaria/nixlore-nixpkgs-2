From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] python3Packages.cocotb: 1.5.1 -> 1.5.2
Date: Sat, 29 May 2021 20:55:07 +0000
Message-ID: <124130.rc641983322@nixpkgs.nixlore.dev>
In-Reply-To: <124130.patch.1de0b0e5eb86@nixpkgs.nixlore.dev>
References: <124130@nixpkgs.nixlore.dev> <124130.patch.1de0b0e5eb86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124130#discussion_r641983322
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cocotb/default.nix b/pkgs/development/python-modules/cocotb/default.nix
> @@ -1,19 +1,31 @@
> [...]
>    };
>  
> -  propagatedBuildInputs = [
> -    setuptools
> -  ];
> +  nativeBuildInputs = [ setuptools-scm ];
> +
> +  buildInputs = [ setuptools ];

if it's used at runtime, this should be in propagatedBuildInputs
