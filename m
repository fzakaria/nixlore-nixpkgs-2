From: "sund3RRR" <sund3RRR@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Wed, 12 Jul 2023 17:55:48 +0000
Message-ID: <242681.rc1261539670@nixpkgs.nixlore.dev>
In-Reply-To: <242681.rc1259298105@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev> <242681.rc1259298105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#discussion_r1261539670
X-GitHub-Login: sund3RRR
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/collision/default.nix b/pkgs/applications/misc/collision/default.nix
> @@ -0,0 +1,159 @@
> [...]
> +      repo = "gi-crystal";
> +      rev = "refs/tags/v0.16.0";
> +      name = "gi-crystal";
> +      hash = "sha256-ij4U8BoSNHpkh5SmvoH5anGB/ZdvmC5zDwJCusR/s/c=";
> +    };
> +
> +  # project dependencies
> +  dependencies = [

It would certainly be cool to package the `gi-crystal` and use it for next derivations. Unfortunately, the `gi-crystal` doesn't quite match the concept of `nix`, because in order to use it, you need to copy it to the project folder and run it from there. It is not possible to specify an input directory for the binary, only an output.
```
./gi-crystal --help
Usage: generator [binding-config]
    -h, --help                       Show this help
    --version                        Show gi-crystal version
    -o=DIRECTORY                     Output directory, default: "lib/gi-crystal/src/auto"
    --doc                            Disable documentation generation on generated code
    --no-doc                         Disable documentation generation on generated code
```
