From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ytdlp-gui: init at 0.2.5
Date: Tue, 25 Apr 2023 18:37:03 +0000
Message-ID: <224140.rc1176892182@nixpkgs.nixlore.dev>
In-Reply-To: <224140.patch.c972ea25686f@nixpkgs.nixlore.dev>
References: <224140@nixpkgs.nixlore.dev> <224140.patch.c972ea25686f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224140#discussion_r1176892182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ytdlp-gui/default.nix b/pkgs/applications/misc/ytdlp-gui/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +        install -Dm644 "$src/data/icons/$_size/apps/ytdlp-gui.png" "$out/share/icons/hicolor/$_size/apps/ytdlp-gui.png"
> +    done
> +    install -Dm644 "$src/data/applications/ytdlp-gui.desktop" -t "$out/share/applications/"
> +  '';
> +
> +  postFixup = ''
> +    wrapProgram $out/bin/ytdlp-gui \
> +      --prefix PATH : ${lib.makeBinPath [ pkgs.gnome.zenity pkgs.libsForQt5.kdialog]}\

```suggestion
      --prefix PATH : ${lib.makeBinPath [ gnome.zenity libsForQt5.kdialog]}\
```
