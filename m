From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Sat, 14 Jan 2023 16:33:15 +0000
Message-ID: <210593.rc1070329273@nixpkgs.nixlore.dev>
In-Reply-To: <210593.patch.d40141c72740@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev> <210593.patch.d40141c72740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#discussion_r1070329273
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -108,6 +106,10 @@ let
>  
>      preFixup = ''
>        gappsWrapperArgs+=(
> +        --set GTK_USE_PORTAL 1
> +        ${ # we cannot use runtimeDependencies otherwise libdbusmenu do not work on kde
> +          lib.optionalString stdenv.isLinux
> +          "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ (lib.getLib systemd) fontconfig.lib libdbusmenu wayland ]}"}

Why are you moving _all_ `runtimeDependencies` here? Shouldn't you only move `libdbusmenu` here?
