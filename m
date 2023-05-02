From: "camillemndn" <camillemndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zotero-dev: init at 7.0.0
Date: Tue, 02 May 2023 03:56:56 +0000
Message-ID: <227053.rc1182060423@nixpkgs.nixlore.dev>
In-Reply-To: <227053.rc1181920488@nixpkgs.nixlore.dev>
References: <227053@nixpkgs.nixlore.dev> <227053.rc1181920488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227053#discussion_r1182060423
X-GitHub-Login: camillemndn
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

I think we need Firefox 102 precisely, according to this: https://www.zotero.org/support/dev/zotero_7_for_developers. Is there another way to pin the version instead of the package name?
