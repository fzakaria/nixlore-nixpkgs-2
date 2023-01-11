From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] gawk: disable PIE
Date: Wed, 11 Jan 2023 14:49:27 +0000
Message-ID: <210136.rc1067084888@nixpkgs.nixlore.dev>
In-Reply-To: <210136.rc1066646755@nixpkgs.nixlore.dev>
References: <210136@nixpkgs.nixlore.dev> <210136.rc1066646755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210136#discussion_r1067084888
X-GitHub-Login: alyssais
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

Only if we're otherwise likely to get through staging-next without another full rebuild, in which case we could make this conditional and immediately make it unconditional in staging.  I don't like conditionals where they're not necessary, because they tend to stick around forever and cause most of the portability problems in Nixpkgs.

@vcunat how is staging-next doing? Is it worth making this conditional and then changing it back in staging to avoid a full staging next rebuild?
