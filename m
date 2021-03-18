From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] nixos/github-runner: init at v2.277.1
Date: Thu, 18 Mar 2021 20:52:58 +0000
Message-ID: <116775.rc597234295@nixpkgs.nixlore.dev>
In-Reply-To: <116775.patch.cd24f4f10414@nixpkgs.nixlore.dev>
References: <116775@nixpkgs.nixlore.dev> <116775.patch.cd24f4f10414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116775#discussion_r597234295
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/continuous-integration/github-runner/default.nix b/pkgs/development/tools/continuous-integration/github-runner/default.nix
> @@ -0,0 +1,259 @@
> [...]
> +    ./patches/ignore-self-update.patch
> +  ];
> +
> +  postPatch = ''
> +    # Relax the version requirement
> +    substituteInPlace src/global.json \
> +      --replace '3.1.302' \
> +                '${dotnetSdk.version}'

```suggestion
      --replace '3.1.302' '${dotnetSdk.version}'
```
