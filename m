From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dotnetCorePackages.dotnet_8: build from source
Date: Thu, 08 Sep 2022 11:45:52 +0000
Message-ID: <190129.rc965852731@nixpkgs.nixlore.dev>
In-Reply-To: <190129.rc965447706@nixpkgs.nixlore.dev>
References: <190129@nixpkgs.nixlore.dev> <190129.rc965447706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190129#discussion_r965852731
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/default.nix b/pkgs/development/compilers/dotnet/default.nix
> @@ -27,4 +27,14 @@ rec {
>    sdk_2_1 = throw "Dotnet SDK 2.1 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
>    sdk_2_2 = throw "Dotnet SDK 2.2 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
>    sdk_3_0 = throw "Dotnet SDK 3.0 is EOL, please use 3.1 (LTS), 5.0 (Current) or 6.0 (LTS)";
> +
> +  sdk = callPackage ./sdk { inherit (buildAttrs) buildNetSdk; };
> +  # TODO: split these up
> +  runtime = sdk;
> +  aspnetcore = sdk;

Totally agree, splitting up the built output is something I've been playing with, but I didn't have it ready.

On arch for example, they split it up into a bunch of packages: https://github.com/archlinux/svntogit-community/blob/packages/dotnet-core/trunk/PKGBUILD

I'll probably start by trying to mirror sdk/runtime/aspnetcore of the existing binary sdks.

I'd love to be able to be able to do something like symlink the runtime into the sdk package, or allow the runtime (cli) to find the sdk using some nix-friendly method, but a lot of dotnet stuff is not very symlink friendly.
