From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildDotnetModule: add support for local project references
Date: Mon, 13 Dec 2021 13:26:06 +0000
Message-ID: <150066.rc767754323@nixpkgs.nixlore.dev>
In-Reply-To: <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
References: <150066@nixpkgs.nixlore.dev> <150066.patch.06477cccf743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150066#discussion_r767754323
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/build-dotnet-module/default.nix b/pkgs/build-support/build-dotnet-module/default.nix
> @@ -167,7 +181,15 @@ let
>            "''${dotnetInstallFlags[@]}"  \
>            "''${dotnetFlags[@]}"
>        done
> -    '' + (if executables != null then ''
> +    '' + (if packNupkg == true then ''

`lib.optionalString packNupkg ''`
