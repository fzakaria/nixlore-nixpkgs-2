From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinta: 2.0.1 -> 2.0.2, add translations
Date: Sun, 16 Jan 2022 18:02:03 +0000
Message-ID: <155224.rc785476059@nixpkgs.nixlore.dev>
In-Reply-To: <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
References: <155224@nixpkgs.nixlore.dev> <155224.patch.78abd4df66a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155224#discussion_r785476059
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pinta/default.nix b/pkgs/applications/graphics/pinta/default.nix
> @@ -37,35 +40,39 @@ buildDotnetModule rec {
> [...]
> +  # TODO: use upstream build system
> +  postBuild = ''
> +    # Substitute translation placeholders
> +    intltool-merge -x po/ xdg/pinta.appdata.xml.in xdg/pinta.appdata.xml
> +    intltool-merge -d po/ xdg/pinta.desktop.in xdg/pinta.desktop
>  
> -    # Copy runtime icons
> -    cp -r Pinta.Resources/icons/hicolor/16x16/* $out/share/icons/hicolor/16x16/

No need to manually copy icon again ²?
