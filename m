From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credstash: fix nativeBuildInputs
Date: Tue, 07 Jul 2020 16:30:47 +0000
Message-ID: <92561.rc450993957@nixpkgs.nixlore.dev>
In-Reply-To: <92561.rc450990461@nixpkgs.nixlore.dev>
References: <92561@nixpkgs.nixlore.dev> <92561.rc450990461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92561#discussion_r450993957
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/credstash/default.nix b/pkgs/development/python-modules/credstash/default.nix
> @@ -17,7 +17,7 @@ buildPythonPackage rec {
>    # file ensures that Python imports the module from site-packages library.
>    postInstall = "rm $out/bin/credstash.py";
>  
> -  nativeBuildInputs = [ nose ];
> +  nativeBuildInputs = [ pytest ];

you also need to list this as an input to the nix expression:
```
undefined variable 'pytest' at /var/lib/ofborg/checkout/repo/38dca4e3aa6bca43ea96d2fcc04e8229/mr-est/packet-spot-eval-3/pkgs/development/python-modules/credstash/default.nix:20:25
```
