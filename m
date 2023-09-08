From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klipper: fix cross compilation
Date: Fri, 08 Sep 2023 14:27:42 +0000
Message-ID: <254017.rc1319945162@nixpkgs.nixlore.dev>
In-Reply-To: <254017.patch.a4f6862fb17a@nixpkgs.nixlore.dev>
References: <254017@nixpkgs.nixlore.dev> <254017.patch.a4f6862fb17a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254017#discussion_r1319945162
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
> @@ -38,6 +38,10 @@ stdenv.mkDerivation rec {
>        substituteInPlace $file \
>          --replace '/usr/bin/env python2' '/usr/bin/env python'
>      done
> +
> +    # needed for cross compilation
> +    substituteInPlace ./chelper/__init__.py \
> +      --replace 'GCC_CMD = "gcc"' 'GCC_CMD = '${stdenv.cc.targetPrefix}cc"'

```suggestion
      --replace 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
```
