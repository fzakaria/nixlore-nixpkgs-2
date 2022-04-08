From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] home-assistant: handle packages with extra requirements
Date: Fri, 08 Apr 2022 11:49:46 +0000
Message-ID: <167630.rc846032770@nixpkgs.nixlore.dev>
In-Reply-To: <167630.rc845672318@nixpkgs.nixlore.dev>
References: <167630@nixpkgs.nixlore.dev> <167630.rc845672318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167630#discussion_r846032770
X-GitHub-Login: mweinelt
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

Yeah, just leftovers from when I was checking out the tests. There are no tests, but I still need to pass the dependencies in for the imports check.
