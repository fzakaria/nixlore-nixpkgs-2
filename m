From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.requests-http-signature: fix error in tests
Date: Fri, 30 Apr 2021 12:22:05 +0000
Message-ID: <120987.rc623834551@nixpkgs.nixlore.dev>
In-Reply-To: <120987.patch.2fb0413bd085@nixpkgs.nixlore.dev>
References: <120987@nixpkgs.nixlore.dev> <120987.patch.2fb0413bd085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120987#discussion_r623834551
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-http-signature/default.nix b/pkgs/development/python-modules/requests-http-signature/default.nix
> @@ -17,8 +19,10 @@ buildPythonPackage rec {
>      sha256 = "0y96wsbci296m1rcxx0ybx8r44rdvyb59p1jl27p7rgz7isr3kx1";
>    };
>  
> -  propagatedBuildInputs = [ requests ];
> +  propagatedBuildInputs = [ requests ]
> +    ++ lib.optional enableCryptography cryptography;
>  
> +  checkInputs = [ cryptography ];

```suggestion
  propagatedBuildInputs = [ requests cryptography ];

```
