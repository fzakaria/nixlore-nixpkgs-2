From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cudaPackages_12.cudatoolkit: hotfix after switching to autoPatchelfHook
Date: Thu, 06 Apr 2023 19:13:57 +0000
Message-ID: <224986.rc1160163664@nixpkgs.nixlore.dev>
In-Reply-To: <224986.rc1160155256@nixpkgs.nixlore.dev>
References: <224986@nixpkgs.nixlore.dev> <224986.rc1160155256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224986#discussion_r1160163664
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/cudatoolkit/common.nix b/pkgs/development/compilers/cudatoolkit/common.nix
> @@ -67,13 +72,21 @@ backendStdenv.mkDerivation rec {
> [...]
>    ] ++ lib.optionals (lib.versionOlder version "11") [
>      libsForQt5.wrapQtAppsHook
> +  ] ++ lib.optionals (lib.versionAtLeast version "11.8") [
> +    qt6Packages.wrapQtAppsHook
>    ];
> -  buildInputs = [
> +  buildInputs =
> +    lib.optionals (lib.versionOlder version "11") [

All of nixpkgs using nixpkgs-fmt so that I don't have to stop myself running `<Space>,f` prior to `:Gw` - WHEEEEEN
