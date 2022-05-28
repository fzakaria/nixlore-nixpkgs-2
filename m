From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sm64ex-coop: init at 0.pre+date=2022-05-14
Date: Sat, 28 May 2022 21:29:46 +0000
Message-ID: <174759.rc884180495@nixpkgs.nixlore.dev>
In-Reply-To: <174759.rc883185738@nixpkgs.nixlore.dev>
References: <174759@nixpkgs.nixlore.dev> <174759.rc883185738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174759#discussion_r884180495
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/sm64ex/generic.nix b/pkgs/games/sm64ex/generic.nix
> @@ -0,0 +1,83 @@
> [...]
> +stdenv.mkDerivation rec {
> +  inherit pname version src postInstall;
> +
> +  nativeBuildInputs = [
> +    python3
> +    pkg-config
> +    hexdump
> +  ] ++ attrs.nativeBuildInputs or [ ];

Tried the thing with `attrs` at first as well, but hit infinite recursion:
```
error: infinite recursion encountered
       at /home/ivv/nix/nixpkgs/pkgs/games/sm64ex/generic.nix:42:8:

           41|     hexdump
           42|   ] ++ nativeBuildInputs;
             |        ^
           43|

       … while evaluating 'imap1'
```
While it works with `attrs.nativeBuildInputs`. I did change it from `nativeBuildInputs or [ ]` -> `nativeBuildInputs`  though :+1:
