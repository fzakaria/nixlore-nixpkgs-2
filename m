From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] _1password: 1.1.1 -> 1.2.0
Date: Mon, 06 Jul 2020 11:17:53 +0000
Message-ID: <92375.rc450153176@nixpkgs.nixlore.dev>
In-Reply-To: <92375.patch.fb391e5dc562@nixpkgs.nixlore.dev>
References: <92375@nixpkgs.nixlore.dev> <92375.patch.fb391e5dc562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92375#discussion_r450153176
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
> @@ -1,50 +1,57 @@
> [...]
>      } else fetchurl {
>        url = "https://cache.agilebits.com/dist/1P/op/pkg/v${version}/op_darwin_amd64_v${version}.pkg";
> -      sha256 = "16inwxkrky4xwlr7vara1l8kapdgjg3kfq1l94i5855782hn4ppm";
> +      sha256 = "0sc5fi55gcbjmj5cp9clilkdz7c6nzqyyh1fficfafh8il4qvki6";
>      };
>  
> +  nativeBuildInputs = [ installShellFiles ]
> +  ++ stdenv.lib.optionals stdenv.isLinux [ autoPatchelfHook ];

I think it's more conventional to indent the `++` here with two spaces. You could check with `nixpkgs-fmt`.
