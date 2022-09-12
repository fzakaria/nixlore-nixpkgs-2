From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dotnet-sdk: fix elf auto patching, add tests, misc cleanup
Date: Mon, 12 Sep 2022 12:38:46 +0000
Message-ID: <190803.rc968365184@nixpkgs.nixlore.dev>
In-Reply-To: <190803.rc968034692@nixpkgs.nixlore.dev>
References: <190803@nixpkgs.nixlore.dev> <190803.rc968034692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190803#discussion_r968365184
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dotnet/build-dotnet.nix b/pkgs/development/compilers/dotnet/build-dotnet.nix
> @@ -77,24 +73,30 @@ stdenv.mkDerivation rec {
> [...]
> -    wrapProgram $out/bin/dotnet \
> -      --prefix LD_LIBRARY_PATH : ${icu}/lib
> -  '';
> -
>    doInstallCheck = true;
>    installCheckPhase = ''
> -    # Fixes cross
> -    export DOTNET_SYSTEM_GLOBALIZATION_INVARIANT=1

No.  Can you point me at example of how to test this?  I'm not really clear on what cross configs are supported.
