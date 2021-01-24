From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmTools: fix cross compilation
Date: Sun, 24 Jan 2021 21:55:52 +0000
Message-ID: <109636.rc563380256@nixpkgs.nixlore.dev>
In-Reply-To: <109636.patch.e56bddf0dfad@nixpkgs.nixlore.dev>
References: <109636@nixpkgs.nixlore.dev> <109636.patch.e56bddf0dfad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109636#discussion_r563380256
X-GitHub-Login: Mic92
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

This is likely needed because `nukeReferences` does not come from `callPackage` context where our cross-compile overlay can override it.
