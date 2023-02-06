From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv-gnu-toolchain-*: init at 2023.01.04
Date: Mon, 06 Feb 2023 20:42:48 +0000
Message-ID: <214185.rc1097897690@nixpkgs.nixlore.dev>
In-Reply-To: <214185.rc1094622861@nixpkgs.nixlore.dev>
References: <214185@nixpkgs.nixlore.dev> <214185.rc1094622861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214185#discussion_r1097897690
X-GitHub-Login: GenericNerdyUsername
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/riscv-gnu-toolchain/default.nix b/pkgs/development/compilers/riscv-gnu-toolchain/default.nix
> @@ -0,0 +1,100 @@
> [...]
> +  dontConfigure = true;
> +  dontBuild = true;
> +  installPhase = "cp -r . $out";
> +  dontFixup = true;
> +};
> +
> +srcs_fetched = lib.mapAttrs (name: value: if value ? outPath then value else fetchurl value) srcs;
> +srcs_extracted = lib.mapAttrs (name: value: extract value) srcs_fetched;

three of them use `fetchFromGitHub`, and I'm not aware of a way to make that use `fetchurl` instead of `fetchzip`
