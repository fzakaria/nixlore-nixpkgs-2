From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] step-kms-plugin: init at 0.7.0
Date: Tue, 07 Mar 2023 03:34:03 +0000
Message-ID: <219900.rc1127305787@nixpkgs.nixlore.dev>
In-Reply-To: <219900.rc1127271149@nixpkgs.nixlore.dev>
References: <219900@nixpkgs.nixlore.dev> <219900.rc1127271149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219900#discussion_r1127305787
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/step-kms-plugin/default.nix b/pkgs/tools/security/step-kms-plugin/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +
> +  ldflags = [
> +    "-w"
> +    "-s"
> +    "-X github.com/smallstep/step-kms-plugin/cmd.Version=${version}"
> +  ];
> +
> +  vendorHash = "sha256-Z1hMZGRLiLlrYlyV4GBL+zCPJv+i/EcZPI07RinpY2Q=";

I am getting a different hash than either of yours:

```
error: hash mismatch in fixed-output derivation '/nix/store/gb1lzlha5vfwxnmkr9dgjq8chsclpp56-step-kms-plugin-0.6.1-go-modules.drv':
         specified: sha256-Z1hMZGRLiLlrYlyV4GBL+zCPJv+i/EcZPI07RinpY2Q=
            got:    sha256-AD3gxAtwWT85zQL4yuIbD/C5d5pW7+tRdxGs2S2RS5E=
```

I'm not familiar with this stuff. Could it be pulling from an unstable (different file each time) CDN or something?
