From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault{,-bin}: 1.7.3 -> 1.8.0
Date: Wed, 04 Aug 2021 22:14:25 +0000
Message-ID: <131874.rc682994991@nixpkgs.nixlore.dev>
In-Reply-To: <131874.rc678943520@nixpkgs.nixlore.dev>
References: <131874@nixpkgs.nixlore.dev> <131874.rc678943520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131874#discussion_r682994991
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vault/default.nix b/pkgs/tools/security/vault/default.nix
> @@ -1,27 +1,35 @@
> [...]
> +  preBuild = ''
> +    buildFlagsArray+=(
> +      "-tags=vault"
> +      "-ldflags=\
> +        -s -w \
> +        -X github.com/hashicorp/vault/sdk/version.GitCommit=${src.rev} \
> +        -X github.com/hashicorp/vault/sdk/version.Version=${version} \
> +        -X github.com/hashicorp/vault/sdk/version.VersionPrerelease=")

Done, but considering both uses are frequent enough in `nixpkgs`... :confused:
