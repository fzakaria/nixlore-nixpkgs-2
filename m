From: "mroi" <mroi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: fix cross compilation
Date: Mon, 25 Jan 2021 08:57:16 +0000
Message-ID: <109636.rc563553752@nixpkgs.nixlore.dev>
In-Reply-To: <109636.rc563380256@nixpkgs.nixlore.dev>
References: <109636@nixpkgs.nixlore.dev> <109636.rc563380256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109636#discussion_r563553752
X-GitHub-Login: mroi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/vm/default.nix b/pkgs/build-support/vm/default.nix
> @@ -23,7 +23,7 @@ rec {
>    hd = "vda"; # either "sda" or "vda"
>  
>    initrdUtils = runCommand "initrd-utils"
> -    { buildInputs = [ nukeReferences ];
> +    { nativeBuildInputs = [ buildPackages.nukeReferences ];

Exactly. The alternative would be to pass `nukeReferences` as an argument fulfilled one level up by `callPackage`. I think then the blanket `with pkgs;` should go away as it would overlay these names. Do you think this is the better solution?

In addition to `nukeReferences`, I believe the dependencies `perl`, `perlPackages.XMLSimple`, and `dpkg` further down would need the same treatment.
