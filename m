From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Tue, 20 Jul 2021 12:45:22 +0000
Message-ID: <130380.rc673088242@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#discussion_r673088242
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/core/gnome-settings-daemon/3.36/default.nix b/pkgs/desktops/gnome/core/gnome-settings-daemon/3.36/default.nix
> @@ -0,0 +1,166 @@
> [...]
> +      patchShebangs $f
> +    done
> +  '';
> +
> +  postFixup = ''
> +    # So the polkit policy can reference /run/current-system/sw/bin/gnome-settings-daemon/gsd-backlight-helper
> +    mkdir -p $out/bin/gnome-settings-daemon
> +    ln -s $out/libexec/gsd-backlight-helper $out/bin/gnome-settings-daemon/gsd-backlight-helper

```suggestion
    ln -s $out/libexec/gsd-backlight-helper $out/bin/gsd-backlight-helper
```
