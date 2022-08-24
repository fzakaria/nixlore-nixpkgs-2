From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.39.1 -> 0.40.0
Date: Wed, 24 Aug 2022 21:06:36 +0000
Message-ID: <188095.rc954299989@nixpkgs.nixlore.dev>
In-Reply-To: <188095.patch.153f2f6f067d@nixpkgs.nixlore.dev>
References: <188095@nixpkgs.nixlore.dev> <188095.patch.153f2f6f067d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188095#discussion_r954299989
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/wasmtime/default.nix b/pkgs/development/interpreters/wasmtime/default.nix
> @@ -2,17 +2,22 @@
> [...]
>      fetchSubmodules = true;
>    };
>  
> -  cargoSha256 = "sha256-DnThste0SbBdpGAUYhmwbdQFNEB3LozyDf0X8r2A90Q=";
> +  cargoSha256 = "sha256-wlcYdZ8Akkpicyw74sh4CNwSstCtUJxf+oSEL/mUtKc=";
> +
> +  cargoBuildFlags = [ "--package" "wasmtime-cli"
> +                      "--package" "wasmtime-c-api" ];

```suggestion
  cargoBuildFlags = [
    "--package wasmtime-cli"
    "--package wasmtime-c-api"
  ];
```
I am not sure if the splitting still works. If not we could just do:

```suggestion
  cargoBuildFlags = [
    "--package" "wasmtime-cli"
    "--package" "wasmtime-c-api"
  ];
```
