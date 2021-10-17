From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add support for cross compiling to ESP MCUs
Date: Sun, 17 Oct 2021 17:52:33 +0000
Message-ID: <112401.rc730452258@nixpkgs.nixlore.dev>
In-Reply-To: <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
References: <112401@nixpkgs.nixlore.dev> <112401.patch.76e3852f3dbb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112401#discussion_r730452258
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/parse.nix b/lib/systems/parse.nix
> @@ -410,6 +414,8 @@ rec {
>          then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "mmixware";                   }
>        else if hasPrefix "netbsd" (elemAt l 2)
>          then { cpu = elemAt l 0; vendor = elemAt l 1;    kernel = elemAt l 2;                }
> +      else if (elem (elemAt l 1) ["lx106" "esp32" "esp32s2"])
> +        then { cpu = elemAt l 1; vendor = "unknown"; kernel = "none"; abi = elemAt l 2; }

This parser will not round-trip
```suggestion
        then { cpu = elemAt l 0; vendor = elemAt l 1; kernel = "none"; abi = elemAt l 2; }
```
