From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] confluent-cli: update 3.17.0 -> 3.37.0, add aarch64 darwin and linux
Date: Sun, 08 Oct 2023 23:37:58 +0000
Message-ID: <259683.rc1349796781@nixpkgs.nixlore.dev>
In-Reply-To: <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
References: <259683@nixpkgs.nixlore.dev> <259683.patch.bf89fe6ab26a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259683#discussion_r1349796781
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/confluent-cli/default.nix b/pkgs/development/tools/confluent-cli/default.nix
> @@ -2,17 +2,29 @@
> [...]
> +    # defaults to linux amd64
>      } else {
>        url = "https://s3-us-west-2.amazonaws.com/confluent.cloud/confluent-cli/archives/${version}/confluent_${version}_linux_amd64.tar.gz";
> -      sha256 = "3243beca4fefd49cf067f9a4df4f5072a8ac5dac91638e9f10ef0b0544d30445";
> -    });
> +      hash = "sha256-vJB/0odVA86fZtRh/Cg5KPD8q8CQFENlRzjpI41UOc8=";
> +    }
> +  );

Something like this would be much better, as it doesn't assume a default platform and doesn't have duplicated conditions:

https://github.com/NixOS/nixpkgs/blob/a7e91f0509c6b6d2a7a37aac6622f7469590234d/pkgs/development/compilers/julia/1.9-bin.nix#L29-L46
