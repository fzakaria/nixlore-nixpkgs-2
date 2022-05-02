From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-toml: 1.9.4 -> 2.0.0
Date: Mon, 02 May 2022 03:10:26 +0000
Message-ID: <171184.rc862569363@nixpkgs.nixlore.dev>
In-Reply-To: <171184.patch.ddd70f2eb8bc@nixpkgs.nixlore.dev>
References: <171184@nixpkgs.nixlore.dev> <171184.patch.ddd70f2eb8bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171184#discussion_r862569363
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-toml/default.nix b/pkgs/development/tools/go-toml/default.nix
> @@ -1,17 +1,19 @@
> [...]
>    };
>  
> -  goPackagePath = "github.com/pelletier/go-toml";
> +  vendorSha256 = "sha256-TuyrtUAbT++S3glpCD603KV6QMkOFv5FgnPpYcMjy1I=";
> +
> +  ldflags = [ "-s" "-w" ];
>  
>    excludedPackages = [ "cmd/tomltestgen" ];

```suggestion
  excludedPackages = [ "cmd/tomltestgen" "cmd/gotoml-test-decoder" ];
```
Besides that, LGTM
