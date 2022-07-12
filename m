From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_00/20]_x86=5F64-darwin:_fix_packages_that_won?= =?utf-8?q?=E2=80=99t_build?=
Date: Tue, 12 Jul 2022 19:08:29 +0000
Message-ID: <180931.rc919314993@nixpkgs.nixlore.dev>
In-Reply-To: <180931.rc917439568@nixpkgs.nixlore.dev>
References: <180931@nixpkgs.nixlore.dev> <180931.rc917439568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180931#discussion_r919314993
X-GitHub-Login: reckenrode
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

Not sure I follow. Aren’t aliases for deprecated names?

This change was to correct what I believe was a mistake in the previous patch. The 11.0 SDK originally assumed that `pkgs.darwin.Libsystem` belongs to the SDK, but that’s not necessarily the case. On x86_64-darwin, that’s the 10.12 SDK.
