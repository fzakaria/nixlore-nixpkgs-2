From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix: disable documentation on risc-v
Date: Sat, 08 Jul 2023 09:19:20 +0000
Message-ID: <242019.rc1257187740@nixpkgs.nixlore.dev>
In-Reply-To: <242019.rc1256507521@nixpkgs.nixlore.dev>
References: <242019@nixpkgs.nixlore.dev> <242019.rc1256507521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242019#discussion_r1257187740
X-GitHub-Login: fgaz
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

mdbook does generally work on risc-v though. I tried building the test book included in the mdbook repo and it works. Not sure why it fails here
