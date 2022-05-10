From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] treewide: use non-binary wrapper for wrapGAppsHook where appropriate
Date: Tue, 10 May 2022 18:17:40 +0000
Message-ID: <172320.rc869550083@nixpkgs.nixlore.dev>
In-Reply-To: <172320.rc869185973@nixpkgs.nixlore.dev>
References: <172320@nixpkgs.nixlore.dev> <172320.rc869185973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172320#discussion_r869550083
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/generic.nix b/pkgs/applications/editors/vscode/generic.nix
> @@ -68,7 +68,12 @@ let
> [...]
>      runtimeDependencies = lib.optional stdenv.isLinux [ (lib.getLib systemd) fontconfig.lib libdbusmenu ];
>  
> -    nativeBuildInputs = [ unzip ] ++ lib.optionals stdenv.isLinux [ autoPatchelfHook nodePackages.asar wrapGAppsHook ];
> +    nativeBuildInputs = [ unzip ]
> +      ++ lib.optionals stdenv.isLinux [
> +        autoPatchelfHook
> +        nodePackages.asar
> +        (wrapGAppsHook.override { makeBinaryWrapper = makeWrapper; })

https://github.com/NixOS/nixpkgs/pull/172366
