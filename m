From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gawk: disable PIE
Date: Wed, 11 Jan 2023 07:20:48 +0000
Message-ID: <210136.rc1066646755@nixpkgs.nixlore.dev>
In-Reply-To: <210136.patch.1729975ffc93@nixpkgs.nixlore.dev>
References: <210136@nixpkgs.nixlore.dev> <210136.patch.1729975ffc93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210136#discussion_r1066646755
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

That would be a full rebuild on `linux` as well. Worth adding musl-specific conditional here?
