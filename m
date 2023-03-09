From: "GenericNerdyUsername" <GenericNerdyUsername@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] riscv-gnu-toolchain-*: init at 2023.01.04
Date: Thu, 09 Mar 2023 16:25:37 +0000
Message-ID: <214185.rc1131282551@nixpkgs.nixlore.dev>
In-Reply-To: <214185.rc1094622861@nixpkgs.nixlore.dev>
References: <214185@nixpkgs.nixlore.dev> <214185.rc1094622861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214185#discussion_r1131282551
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

some use `fetchFromGitHub`, and some use `fetchurl`. This means we have a mix of compressed and uncompressed sources
