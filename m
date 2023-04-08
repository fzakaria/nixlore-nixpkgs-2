From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] flutter: 3.3.8 -> 3.7.9
Date: Sat, 08 Apr 2023 01:38:55 +0000
Message-ID: <224090.rc1161043168@nixpkgs.nixlore.dev>
In-Reply-To: <224090.patch.e8210b1596ce@nixpkgs.nixlore.dev>
References: <224090@nixpkgs.nixlore.dev> <224090.patch.e8210b1596ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224090#discussion_r1161043168
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/flutter/flutter.nix b/pkgs/development/compilers/flutter/flutter.nix
> @@ -55,37 +71,67 @@ let
> [...]
> +        xz
> +      ]}
> +      ' $out/bin/flutter
> +    '';
> +
>      doInstallCheck = true;
> -    nativeInstallCheckInputs = [ which ];
> +    installCheckInputs = [ which git ];

These binaries are to be executed on the build platform in install check phase, they belong to `nativeInstallCheckInputs`
