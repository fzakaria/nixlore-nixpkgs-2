From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/security/wrappers: fix for #98863
Date: Wed, 16 Nov 2022 19:13:18 +0000
Message-ID: <201536.rc1024411820@nixpkgs.nixlore.dev>
In-Reply-To: <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
References: <201536@nixpkgs.nixlore.dev> <201536.patch.c01df3508556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201536#discussion_r1024411820
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/wrappers/default.nix b/nixos/modules/security/wrappers/default.nix
> @@ -92,7 +90,7 @@ let
>      }:
>      ''
>        cp ${securityWrapper}/bin/security-wrapper "$wrapperDir/${program}"
> -      echo -n "${source}" > "$wrapperDir/${program}.real"
> +      echo -n "${source}" >> "$wrapperDir/${program}"

```suggestion
      # nix-setuid-wrapper reads the path to the program at the end of its ELF structure, allowing to re-use the same binary without recompiling it.
      echo -n "${source}" >> "$wrapperDir/${program}"
```
