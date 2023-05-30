From: "ConnorBaker" <ConnorBaker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cudaPackages: show informative error when targeting unsupported capability
Date: Tue, 30 May 2023 15:17:54 +0000
Message-ID: <234097.rc1210443270@nixpkgs.nixlore.dev>
In-Reply-To: <234097.rc1206400007@nixpkgs.nixlore.dev>
References: <234097@nixpkgs.nixlore.dev> <234097.rc1206400007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234097#discussion_r1210443270
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/flags.nix b/pkgs/development/compilers/cudatoolkit/flags.nix
> @@ -136,10 +142,15 @@ let
> [...]
>    };
>  
>  in
> +# All of the requested config.cudaCapabilities *must* be in supportedCapabilities.
> +assert asserts.assertMsg
> +  (unsupportedCapabilities == [ ])
> +  ("CUDA version ${cudaVersion} does not support the following requested capabilities: "
> +    + strings.concatStringsSep ", " unsupportedCapabilities);

@SomeoneSerge building `torch` hides the source of the error :(

```console
$ nix build --impure -L .#python3Packages.torch
error:
       … while evaluating the attribute 'drvPath'

         at /nix/store/9pm8mkf5dp11715mfn865xxd26snz8n9-source/lib/customisation.nix:228:7:

          227|     in commonAttrs // {
          228|       drvPath = assert condition; drv.drvPath;
             |       ^
          229|       outPath = assert condition; drv.outPath;

       … while evaluating the attribute 'drvPath'

         at /nix/store/9pm8mkf5dp11715mfn865xxd26snz8n9-source/lib/customisation.nix:228:7:

          227|     in commonAttrs // {
          228|       drvPath = assert condition; drv.drvPath;
             |       ^
          229|       outPath = assert condition; drv.outPath;

       (stack trace truncated; use '--show-trace' to show the full trace)

       error: CUDA version 11.7 does not support the following requested capabilities: 8.9
```
