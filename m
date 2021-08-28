From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: fix tests
Date: Sat, 28 Aug 2021 00:02:04 +0000
Message-ID: <135912.rc697771267@nixpkgs.nixlore.dev>
In-Reply-To: <135912.patch.8152b2725306@nixpkgs.nixlore.dev>
References: <135912@nixpkgs.nixlore.dev> <135912.patch.8152b2725306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135912#discussion_r697771267
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -13,16 +13,24 @@ buildGoModule rec {
> [...]
>      "-X github.com/open-policy-agent/conftest/internal/commands.version=${version}"
>    ];
>  
> +  HOME = "$TMPDIR";
> +
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    $out/bin/conftest --version | grep ${version} > /dev/null

```suggestion

  doInstallCheck = true;
  installCheckPhase = ''
    export HOME=$(mktemp -d)
    $out/bin/conftest --version | grep ${version} > /dev/null
```
