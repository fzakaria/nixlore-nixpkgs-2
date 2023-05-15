From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dog: support cross-compilation
Date: Mon, 15 May 2023 20:06:25 +0000
Message-ID: <232081.rc1194310740@nixpkgs.nixlore.dev>
In-Reply-To: <232081.patch.f1ad4e2582b9@nixpkgs.nixlore.dev>
References: <232081@nixpkgs.nixlore.dev> <232081.patch.f1ad4e2582b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232081#discussion_r1194310740
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/dog/default.nix b/pkgs/tools/system/dog/default.nix
> @@ -10,15 +10,19 @@ stdenv.mkDerivation rec {
> [...]
>  
>    patchPhase = ''
> +    runHook prePatch
>      substituteInPlace Makefile \
> -      --replace "gcc" "cc"
> +      --replace "gcc" "$CC"
> +    runHook postPatch
>    '';

this can just be moved to postPatch
