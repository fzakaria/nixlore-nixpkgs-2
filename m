From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appflowy: init at 0.0.2
Date: Mon, 03 Jan 2022 14:22:24 +0000
Message-ID: <153333.rc777504783@nixpkgs.nixlore.dev>
In-Reply-To: <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
References: <153333@nixpkgs.nixlore.dev> <153333.patch.79e65cb57db2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153333#discussion_r777504783
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/appflowy/default.nix b/pkgs/applications/office/appflowy/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    mkdir -p $out/share/applications/
> +    mkdir -p $out/bin/
> +
> +    # Copy archive contents to the outpout directory
> +    cp -r ./* $out/opt/
> +
> +    # Create the desktop file
> +    echo -e "[Desktop Entry] \nName=AppFlowy \nComment=An Open Source Alternative to Notion \nIcon=$out/opt/flowy_logo.svg \nExec=$out/bin/appflowy \nCategories=Office \nType=Application \nTerminal=false" > $out/share/applications/appflowy.desktop

Use the desktopItems attribute and `copyDesktopItems`. See [here](https://github.com/NixOS/nixpkgs/blob/75a86ab9f5691930f79de6c72e9f80eb280cf2dd/pkgs/games/dhewm3/default.nix#L27) and [here](https://github.com/NixOS/nixpkgs/blob/75a86ab9f5691930f79de6c72e9f80eb280cf2dd/pkgs/games/dhewm3/default.nix#L24) for an example
