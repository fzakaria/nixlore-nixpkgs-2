From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] criterion: 2.3.3 -> 2.4.1
Date: Sun, 17 Jul 2022 17:53:16 +0000
Message-ID: <181821.rc922875348@nixpkgs.nixlore.dev>
In-Reply-To: <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
References: <181821@nixpkgs.nixlore.dev> <181821.patch.bff379e9ed90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181821#discussion_r922875348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/criterion/default.nix b/pkgs/development/libraries/criterion/default.nix
> @@ -30,7 +35,12 @@ stdenv.mkDerivation rec {
> [...]
>      export LD_LIBRARY_PATH=`pwd`''${LD_LIBRARY_PATH:+:}$LD_LIBRARY_PATH
>    '';
> -  checkTarget = "criterion_tests test";
> +  checkTarget = "test";
> +
> +  patchPhase = ''
> +    patchShebangs ci/isdir.py
> +    patchShebangs src/protocol/gen-pb.py

```suggestion
    patchShebangs ci/isdir.py src/protocol/gen-pb.py
```
