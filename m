From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gawk: disable PIE
Date: Wed, 11 Jan 2023 15:48:06 +0000
Message-ID: <210136.rc1067157054@nixpkgs.nixlore.dev>
In-Reply-To: <210136.rc1066646755@nixpkgs.nixlore.dev>
References: <210136@nixpkgs.nixlore.dev> <210136.rc1066646755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210136#discussion_r1067157054
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
> @@ -52,6 +52,9 @@ stdenv.mkDerivation rec {
>      "AR=${stdenv.cc.targetPrefix}ar"
>    ];
>  
> +  # PIE is incompatible with the "persistent malloc" ("pma") feature.
> +  hardeningDisable = [ "pie" ];

I'll undo the conditional in `staging` as soon as it gets merged to `staging`.
