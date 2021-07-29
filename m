From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vault{,-bin}: 1.7.3 -> 1.8.0
Date: Thu, 29 Jul 2021 08:35:08 +0000
Message-ID: <131874.rc678943520@nixpkgs.nixlore.dev>
In-Reply-To: <131874.patch.3e97a1f670cb@nixpkgs.nixlore.dev>
References: <131874@nixpkgs.nixlore.dev> <131874.patch.3e97a1f670cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131874#discussion_r678943520
X-GitHub-Login: SuperSandro2000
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

```suggestion
    buildFlagsArray+=(
      "-tags=vault"
    )

    ldflags = [
      "-s" "-w"
      "-X github.com/hashicorp/vault/sdk/version.GitCommit=${src.rev}"
      "-X github.com/hashicorp/vault/sdk/version.Version=${version}"
      "-X github.com/hashicorp/vault/sdk/version.VersionPrerelease="
    ];
```
