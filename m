From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: init at 0.0.2
Date: Mon, 03 Jan 2022 14:24:08 +0000
Message-ID: <153333.rc777505785@nixpkgs.nixlore.dev>
In-Reply-To: <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
References: <153333@nixpkgs.nixlore.dev> <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153333#discussion_r777505785
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    # Create the desktop file
> +    echo -e "[Desktop Entry] \nName=AppFlowy \nComment=An Open Source Alternative to Notion \nIcon=$out/opt/flowy_logo.svg \nExec=$out/bin/appflowy \nCategories=Office \nType=Application \nTerminal=false" > $out/share/applications/appflowy.desktop
> +
> +    # Add missing libraries to appflowy using the ones it comes with
> +    makeWrapper $out/opt/app_flowy $out/opt/app_flowy_warpped --set LD_LIBRARY_PATH "$out/opt/lib/"
> +
> +    # Symlink wrapper
> +    ln -s $out/opt/app_flowy_warpped $out/bin/appflowy

```suggestion
    # Add missing libraries to appflowy using the ones it comes with
    makeWrapper $out/opt/app_flowy $out/bin/appflowy \
      --set LD_LIBRARY_PATH "$out/opt/lib/"
```
Why do we need to link it? Can't we just immediately write the wrapper to the location?
