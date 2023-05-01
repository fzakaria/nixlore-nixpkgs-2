From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Mon, 01 May 2023 21:51:35 +0000
Message-ID: <227053.rc1181920488@nixpkgs.nixlore.dev>
In-Reply-To: <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.patch.64a9f162cfd8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1181920488
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/zotero-dev/default.nix b/pkgs/applications/office/zotero-dev/default.nix
> @@ -0,0 +1,400 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper python3 unzip zip perl rsync wrapGAppsHook ];
> +  buildInputs = [ gsettings-desktop-schemas glib gtk3 gnome.adwaita-icon-theme dconf ];
> +
> +  configurePhase = ''
> +    mkdir xulrunner
> +    cp -Lr ${firefox-esr-102-unwrapped}/lib/firefox xulrunner

```suggestion
    cp -Lr ${firefox-esr-unwrapped}/lib/firefox xulrunner
```
or do we need that exact version of firefox? I think the alias is going away with the next esr bump anyway and this would probably be updated.
