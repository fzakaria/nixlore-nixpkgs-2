From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 20:56:47 +0000
Message-ID: <155224.rc785493442@nixpkgs.nixlore.dev>
In-Reply-To: <155224.rc785478596@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.rc785478596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785493442
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -37,35 +40,41 @@ buildDotnetModule rec {
> [...]
> +    intltool-merge -d po/ xdg/pinta.desktop.in xdg/pinta.desktop
>  
> -    # Copy runtime icons
> -    cp -r Pinta.Resources/icons/hicolor/16x16/* $out/share/icons/hicolor/16x16/
> +    # Build translations
> +    dotnet msbuild Pinta \
> +      -p:ContinuousIntegrationBuild=true \
> +      -p:Deterministic=true \

That's a good idea, thanks! I think we can just append it to `dotnetFlags`, since that should get added to every invocation of dotnet.
