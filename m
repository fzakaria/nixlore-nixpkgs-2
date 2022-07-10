From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Sun, 10 Jul 2022 19:53:56 +0000
Message-ID: <180931.rc917439568@nixpkgs.nixlore.dev>
In-Reply-To: <180931.patch.a051cd4c159f@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.patch.a051cd4c159f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r917439568
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/default.nix
> @@ -46,7 +46,7 @@ let
>      inherit MacOSX-SDK;
>  
>      Libsystem = callPackage ./libSystem.nix {};
> -    LibsystemCross = pkgs.darwin.Libsystem;
> +    LibsystemCross = packages.Libsystem;

Are we sure this is fine? I feel like it'd have been defined as an alias before if that was the case.
