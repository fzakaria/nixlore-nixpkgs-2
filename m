From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix fcitx5
Date: Sun, 17 Jan 2021 18:51:53 +0000
Message-ID: <109649.rc559222615@nixpkgs.nixlore.dev>
In-Reply-To: <109649.patch.9e58c856a0f7@nixpkgs.nixlore.dev>
References: <109649@nixpkgs.nixlore.dev> <109649.patch.9e58c856a0f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109649#discussion_r559222615
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/with-addons.nix b/pkgs/tools/inputmethods/fcitx5/with-addons.nix
> @@ -12,6 +12,14 @@ symlinkJoin {
> [...]
> +
> +    desktop=share/applications/org.fcitx.Fcitx5.desktop
> +    autostart=etc/xdg/autostart/org.fcitx.Fcitx5.desktop
> +    rm $out/$desktop
> +    rm $out/$autostart
> +    cp ${fcitx5}/$desktop $out/$desktop
> +    sed -i $out/$desktop -e "s|^Exec=.*|Exec=$out/bin/fcitx5|g"
> +    cp $out/$desktop $out/$autostart

```suggestion
    ln -s $out/$desktop $out/$autostart
```
