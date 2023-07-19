From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable documentation on risc-v
Date: Wed, 19 Jul 2023 11:19:17 +0000
Message-ID: <242019.rc1267931328@nixpkgs.nixlore.dev>
In-Reply-To: <242019.rc1256507521@nixpkgs.nixlore.dev>
References: <242019@nixpkgs.nixlore.dev> <242019.rc1256507521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242019#discussion_r1267931328
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/common.nix b/pkgs/tools/package-management/nix/common.nix
> @@ -50,7 +50,11 @@ in
>  , util-linuxMinimal
>  , xz
>  
> -, enableDocumentation ? !atLeast24 || stdenv.hostPlatform == stdenv.buildPlatform
> +, enableDocumentation ? !atLeast24 || (
> +    (stdenv.hostPlatform == stdenv.buildPlatform) &&
> +    # mdbook errors out on risc-v
> +    !stdenv.buildPlatform.isRiscV

Please make this check based on if mdbook is supported/broken on the platform and change the platform/broken of mdbook accordingly.
