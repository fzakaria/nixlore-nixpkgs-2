From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kitty: fix aarch64-darwin build
Date: Tue, 04 Jan 2022 08:57:03 +0000
Message-ID: <153450.rc777916098@nixpkgs.nixlore.dev>
In-Reply-To: <153450.rc777904025@nixpkgs.nixlore.dev>
References: <153450@nixpkgs.nixlore.dev> <153450.rc777904025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153450#discussion_r777916098
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/kitty/default.nix b/pkgs/applications/terminal-emulators/kitty/default.nix
> @@ -72,6 +72,10 @@ buildPythonApplication rec {
>    # Causes build failure due to warning
>    hardeningDisable = lib.optional stdenv.cc.isClang "strictoverflow";
>  
> +  preBuild = lib.optionalString (lib.versionAtLeast stdenv.hostPlatform.darwinMinVersion "11" && stdenv.isDarwin) ''
> +    MACOSX_DEPLOYMENT_TARGET=10.16

All I can say is that without it the build doesn't work on my `aarch64-darwin` machine and there are other packages that use the same approach in `preBuild` and `preConfigure`. I don't know if the fact that this works is accidental or not.
