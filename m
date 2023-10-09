From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] treewide: make patch urls reproducible
Date: Mon, 09 Oct 2023 05:51:58 +0000
Message-ID: <258431.rc1349879542@nixpkgs.nixlore.dev>
In-Reply-To: <258431.patch.20190215b0c9@nixpkgs.nixlore.dev>
References: <258431@nixpkgs.nixlore.dev> <258431.patch.20190215b0c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258431#discussion_r1349879542
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/udatetime/default.nix b/pkgs/development/python-modules/udatetime/default.nix
> @@ -15,8 +15,9 @@ buildPythonPackage rec {
>  
>    patches = [
>      # fix build with python 3.9
> +    # https://github.com/freach/udatetime/33
>      (fetchpatch {
> -      url = "https://github.com/freach/udatetime/pull/33.patch";
> +      url = "https://github.com/freach/udatetime/compare/75a07891426364f8bf0b44305b00bb1dd90534ae...2cfbc92cb274a80476a45c6c0d387c19e77a9f6e.patch";
>        sha256 = "02wm7ivkv1viqn2wflgd10dgpddfqfrwacmrldigb1mwb79n554j";

Could you please set a `name` when using a url like this.

also

```
75a07891426364f8bf0b44305b00bb1dd90534ae...2cfbc92cb274a80476a45c6c0d387c19e77a9f6e.patch> 100  1450  100  1450    0     0   3947      0 --:--:-- --:--:-- --:--:--  3950
error: hash mismatch in fixed-output derivation '/nix/store/km14gn7xnadk5jpq3c9cxbdp2fk2p6ih-75a07891426364f8bf0b44305b00bb1dd90534ae...2cfbc92cb274a80476a45c6c0d387c19e77a9f6e.patch.drv':
         specified: sha256-kpRi01m8hvVio7kyxbPDrrX7GgjtUceFxXGHPXc8lQs=
            got:    sha256-pPskJnie+9H3qKqf8X37sxB+CH3lpkj7IYl8HfiuV/4=
```
