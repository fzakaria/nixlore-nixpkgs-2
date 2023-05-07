From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Sun, 07 May 2023 15:04:58 +0000
Message-ID: <227053.rc1186868948@nixpkgs.nixlore.dev>
In-Reply-To: <227053.rc1181920488@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.rc1181920488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1186868948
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

Then maybe we should use firefox-esr or add an overwrite for the firefox package but that might break over time, too as some conditionals for old firefox's are sometimes removed. Maintaining old versions of programs is an extra maintenance burden since they collect incompatibilities with other libraries over time.
So I don't really have a good solution here.
