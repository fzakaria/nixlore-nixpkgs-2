From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimony: add desktop item
Date: Sun, 30 May 2021 10:55:18 +0000
Message-ID: <124891.rc642057991@nixpkgs.nixlore.dev>
In-Reply-To: <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
References: <124891@nixpkgs.nixlore.dev> <124891.patch.b80463f8d574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124891#discussion_r642057991
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/antimony/default.nix b/pkgs/applications/graphics/antimony/default.nix
> @@ -27,6 +28,32 @@ in
> [...]
> +          mimeType = "application/x-extension-sb;application/x-antimony;";
> +          extraEntries = ''
> +            StartupWMClass=antimony
> +            Version=1.0
> +          '';
> +        };
> +      in ''
> +        mkdir -p $out/share/applications/

You can save the `mkdir`s by using `install`:
```
install -Dm644 ${desktopFile}/share/applications/* -t $out/share/applications/
install -Dm644 $src/deploy/icon.svg $out/share/icons/hicolor/scalable/apps/antimony.svg
```
