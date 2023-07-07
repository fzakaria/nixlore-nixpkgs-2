From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos: Disable nix-channel
Date: Fri, 07 Jul 2023 22:19:08 +0000
Message-ID: <242098.rc1256554482@nixpkgs.nixlore.dev>
In-Reply-To: <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
References: <242098@nixpkgs.nixlore.dev> <242098.patch.a1d0ee8c5054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242098#discussion_r1256554482
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -272,6 +286,87 @@ let
> [...]
> +        machine.copy_from_host_via_shell(
> +          "${ makeConfig {
> +                inherit bootLoader grubDevice grubIdentifier
> +                        grubUseEfi extraConfig;
> +                forceGrubReinstallCount = 1;
> +                flake = true;
> +              }
> +          }",

```suggestion
          "${makeConfig {
               inherit bootLoader grubDevice grubIdentifier grubUseEfi extraConfig;
               forceGrubReinstallCount = 1;
               flake = true;
            }}",
```
