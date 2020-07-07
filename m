From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] credstash: fix nativeBuildInputs
Date: Tue, 07 Jul 2020 16:25:14 +0000
Message-ID: <92561.rc450990461@nixpkgs.nixlore.dev>
In-Reply-To: <92561.patch.ca396836c6d0@nixpkgs.nixlore.dev>
References: <92561@nixpkgs.nixlore.dev> <92561.patch.ca396836c6d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92561#discussion_r450990461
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

this should really be checkInputs
```suggestion
  checkInputs = [ pytest ];
```
