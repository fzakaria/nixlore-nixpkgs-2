From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycryptodome: Fix the cross compilation
Date: Sat, 20 Jun 2020 14:00:55 +0000
Message-ID: <91161.rc443133180@nixpkgs.nixlore.dev>
In-Reply-To: <91161.rc443126195@nixpkgs.nixlore.dev>
References: <91161@nixpkgs.nixlore.dev> <91161.rc443126195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91161#discussion_r443133180
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycryptodome/default.nix b/pkgs/development/python-modules/pycryptodome/default.nix
> @@ -9,6 +9,10 @@ buildPythonPackage rec {
>      sha256 = "f1add21b6d179179b3c177c33d18a2186a09cc0d3af41ff5ed3f377360b869f2";
>    };
>  
> +  preBuild = ''
> +    export LDSHARED="$CC -shared" # Fix cross compilation, defaults to gcc instead of $CC

It's something that `distutils` uses and it would be best to fix this in our Python abstraction if someone has time for it. I've opened #91171 and added some information there, but I didn't really dig deeper into this. For me this was only a quick fix for cross compiling another package. We can either merge this until we have a proper fix or close this PR (I'm fine with both).
