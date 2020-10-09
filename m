From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-full: fix evaluation
Date: Fri, 09 Oct 2020 12:21:25 +0000
Message-ID: <100072.rc502388662@nixpkgs.nixlore.dev>
In-Reply-To: <100072.patch.c79ff8ddca6a@nixpkgs.nixlore.dev>
References: <100072@nixpkgs.nixlore.dev> <100072.patch.c79ff8ddca6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100072#discussion_r502388662
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform/default.nix b/pkgs/applications/networking/cluster/terraform/default.nix
> @@ -62,21 +62,27 @@ let
> [...]
>              shim = writeText "shim" ''
>                #!${runtimeShell}
> -              exec ${pl}/bin/${repo}_v${version} \$@
> +              exec ${pl}/bin/${pname}_v${version} "$@"
>              '';
>              in ''
> -              TF_0_13_PROVIDER_PATH=$out/plugins/${providerSourceAddress}/${version}/${GOOS}_${GOARCH}/${repo}_v${version}
> +              TF_0_13_PROVIDER_PATH=$out/plugins/${slug}/${version}/${GOOS}_${GOARCH}/${plugin_name}_v${version}

Terraform 0.13 insists on having the `pname` :man_shrugging: 
```suggestion
              TF_0_13_PROVIDER_PATH=$out/plugins/${slug}/${version}/${GOOS}_${GOARCH}/${pname}_v${version}
```

Otherwise it fails on init

```
Error: Failed to validate installed provider

Validating provider hashicorp/cloudinit v1.0.0 failed: provider binary not
found: could not find executable file starting with
terraform-provider-cloudinit
```
