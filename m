From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: bootstrap riscv64-linux (Step 1)
Date: Mon, 25 Oct 2021 13:27:38 +0000
Message-ID: <115406.rc735598108@nixpkgs.nixlore.dev>
In-Reply-To: <115406.patch.8cf96b942644@nixpkgs.nixlore.dev>
References: <115406@nixpkgs.nixlore.dev> <115406.patch.8cf96b942644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115406#discussion_r735598108
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
> @@ -279,6 +280,10 @@ in
>          };
>        };
>      };
> +
> +    # `libtool` comes with obsolete config.sub/config.guess that don't recognize Risc-V.
> +    extraNativeBuildInputs =
> +      lib.optional (localSystem.isRiscV) prevStage.updateAutotoolsGnuConfigScriptsHook;

```suggestion
    extraNativeBuildInputs = lib.optional (localSystem.isRiscV) prevStage.updateAutotoolsGnuConfigScriptsHook;
```
