From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] sd-image-riscv64-qemu: init
Date: Sat, 16 Oct 2021 16:08:29 +0000
Message-ID: <125451.rc730281491@nixpkgs.nixlore.dev>
In-Reply-To: <125451.patch.048cb042d61d@nixpkgs.nixlore.dev>
References: <125451@nixpkgs.nixlore.dev> <125451.patch.048cb042d61d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125451#discussion_r730281491
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/boot.nix b/nixos/tests/boot.nix
> @@ -18,6 +18,16 @@ let
> [...]
> +  sd =
> +    (import ../lib/eval-config.nix {
> +      inherit system;
> +      modules =
> +        [ ../modules/installer/sd-card/sd-image-x86_64.nix
> +          ../modules/testing/test-instrumentation.nix
> +          { sdImage.compressImage = false; }
> +        ];

```suggestion
      modules = [
        ../modules/installer/sd-card/sd-image-x86_64.nix
        ../modules/testing/test-instrumentation.nix
        { sdImage.compressImage = false; }
      ];
```
