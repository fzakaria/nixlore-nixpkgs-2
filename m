From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.datadiff: 1.1.6 -> 2.0.0
Date: Sun, 22 May 2022 19:22:58 +0000
Message-ID: <174018.rc878914572@nixpkgs.nixlore.dev>
In-Reply-To: <174018.patch.e50e5c05c3cc@nixpkgs.nixlore.dev>
References: <174018@nixpkgs.nixlore.dev> <174018.patch.e50e5c05c3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174018#discussion_r878914572
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/datadiff/default.nix b/pkgs/development/python-modules/datadiff/default.nix
> @@ -2,24 +2,35 @@
> [...]
> +    hash = "sha256-VASUQKiW3lJH7i57eqVCX5OayDLDftshAfjTA26Jyqg=";
>    };
>  
> -  buildInputs = [ nose ];
> +  checkInputs = [
> +    nose
> +    six
> +  ];

`checkPhase` should be specified unless `pytestCheckHook` is in `checkInputs`
