From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: handle packages with extra requirements
Date: Fri, 08 Apr 2022 14:28:31 +0000
Message-ID: <167630.rc846169897@nixpkgs.nixlore.dev>
In-Reply-To: <167630.rc845672318@nixpkgs.nixlore.dev>
References: <167630@nixpkgs.nixlore.dev> <167630.rc845672318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167630#discussion_r846169897
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/samsungctl/default.nix b/pkgs/development/python-modules/samsungctl/default.nix
> @@ -11,12 +15,17 @@ buildPythonPackage rec {
> [...]
> +      websocket-client
> +    ];
> +    # interactive_ui requires curses package
> +  };
>  
>    # no tests
> -  doCheck = false;
> +  doCheck = true;

Shouldn't the dependencies be in propagatedBuildInputs if they're required for importing the module?
