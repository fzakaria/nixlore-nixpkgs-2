From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: add desktop item
Date: Sun, 30 May 2021 22:57:21 +0000
Message-ID: <124891.rc642139758@nixpkgs.nixlore.dev>
In-Reply-To: <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
References: <124891@nixpkgs.nixlore.dev> <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124891#discussion_r642139758
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
> @@ -27,6 +28,31 @@ in
> [...]
> +            StartupWMClass=antimony
> +            Version=1.0
> +          '';
> +        };
> +      in ''
> +        install -Dm644 ${desktopFile}/share/applications/* -t $out/share/applications
> +        install -Dm644 $src/deploy/icon.svg $out/share/icons/hicolor/scalable/apps/antimony.svg
> +        install -Dm644 ${./mimetype.xml} $out/share/mime/packages/antimony.xml

Please use copyDesktopItems instead.
