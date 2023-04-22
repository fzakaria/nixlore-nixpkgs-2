From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zathura: disable tests if cross
Date: Sat, 22 Apr 2023 13:13:03 +0000
Message-ID: <224903.rc1174413238@nixpkgs.nixlore.dev>
In-Reply-To: <224903.patch.abab00a89c60@nixpkgs.nixlore.dev>
References: <224903@nixpkgs.nixlore.dev> <224903.patch.abab00a89c60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224903#discussion_r1174413238
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
> @@ -25,16 +25,17 @@ stdenv.mkDerivation rec {
>      "-Dconvert-icon=enabled"
>      "-Dsynctex=enabled"
>      # Make sure tests are enabled for doCheck
> -    "-Dtests=enabled"
> -  ] ++ lib.optional (!stdenv.isLinux) "-Dseccomp=disabled";
> +    (lib.mesonEnable "tests" (finalAttrs.doCheck && stdenv.buildPlatform.canExecute stdenv.hostPlatform))

```suggestion
    (lib.mesonEnable "tests" finalAttrs.finalPackage.doCheck)
```
