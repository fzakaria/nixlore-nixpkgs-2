From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.luv: 0.5.11 -> 0.5.12
Date: Wed, 17 Jan 2024 08:44:50 +0000
Message-ID: <226435.rc1454966651@nixpkgs.nixlore.dev>
In-Reply-To: <226435.rc1454005183@nixpkgs.nixlore.dev>
References: <226435@nixpkgs.nixlore.dev> <226435.rc1454005183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226435#discussion_r1454966651
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/luv/default.nix b/pkgs/development/ocaml-modules/luv/default.nix
> @@ -6,12 +6,12 @@
>  
>  buildDunePackage rec {
>    pname = "luv";
> -  version = "0.5.11";
> +  version = "0.5.12";
>    useDune2 = true;

Since it depends on `fmt` we in reality can't use anything earlier than 4_08 so I set that as the `minimalOcamlVersion`. I did the changes requested and this builds fine: `nix build .#ocaml-ng.ocamlPackages_{5_0,5_1,4_08,4_12,4_14}.luv`
