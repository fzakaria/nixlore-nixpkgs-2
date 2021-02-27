From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimiv-qt: init at 0.8.0
Date: Sat, 27 Feb 2021 09:08:19 +0000
Message-ID: <114507.rc584094070@nixpkgs.nixlore.dev>
In-Reply-To: <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
References: <114507@nixpkgs.nixlore.dev> <114507.patch.4b1a7d1498f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114507#discussion_r584094070
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/vimiv-qt/default.nix b/pkgs/applications/graphics/vimiv-qt/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  install -Dm644 misc/vimiv.desktop "$out/applications/vimiv.desktop"
> +  install -Dm644 misc/org.karlch.vimiv.qt.metainfo.xml "$out/metainfo/org.karlch.vimiv.qt.metainfo.xml"
> +  install -Dm644 LICENSE "$out/licenses/vimiv/LICENSE"
> +  install -Dm644 misc/vimiv.1 "$out/man/man1/vimiv.1"
> +  gzip -n -9 -f  "$out/man/man1/vimiv.1"
> +  ICONSIZES=(16 32 64 128 256 512)
> +  for i in "''${ICONSIZES[@]}"; do install -Dm644 icons/vimiv_''${i}x''${i}.png "$out/icons/hicolor/''${i}x''${i}/apps/vimiv.png"; done
> +  install -Dm644 icons/vimiv.svg "$out/icons/hicolor/scalable/apps/vimiv.svg"

```suggestion
    install -Dm644 misc/vimiv.desktop $out/applications/vimiv.desktop
    install -Dm644 misc/org.karlch.vimiv.qt.metainfo.xml $out/metainfo/org.karlch.vimiv.qt.metainfo.xml
    install -Dm644 LICENSE $out/licenses/vimiv/LICENSE
    install -Dm644 icons/vimiv.svg $out/icons/hicolor/scalable/apps/vimiv.svg
    installManPage misc/vimiv.1

    for i in 16 32 64 128 256 512; do
      install -Dm644 icons/vimiv_''${i}x''${i}.png $out/icons/hicolor/''${i}x''${i}/apps/vimiv.png
    done
```
