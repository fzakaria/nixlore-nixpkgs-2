From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.jupyter_server: fix build on aarch64-darwin
Date: Fri, 07 Oct 2022 10:30:29 +0000
Message-ID: <194832.rc989941687@nixpkgs.nixlore.dev>
In-Reply-To: <194832.patch.c26c5a4371dc@nixpkgs.nixlore.dev>
References: <194832@nixpkgs.nixlore.dev> <194832.patch.c26c5a4371dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194832#discussion_r989941687
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/httpx/default.nix b/pkgs/development/python-modules/httpx/default.nix
> @@ -63,6 +64,9 @@ buildPythonPackage rec {
>      ];
>    };
>  
> +  # trustme uses pyopenssl
> +  doCheck = !(stdenv.isDarwin && stdenv.isAarch64);

same here
