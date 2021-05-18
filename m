From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.clipboard-indicator: 37 -> 38
Date: Tue, 18 May 2021 01:09:06 +0000
Message-ID: <123096.rc633961819@nixpkgs.nixlore.dev>
In-Reply-To: <123096.patch.3210c41ee3ef@nixpkgs.nixlore.dev>
References: <123096@nixpkgs.nixlore.dev> <123096.patch.3210c41ee3ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123096#discussion_r633961819
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/clipboard-indicator/default.nix b/pkgs/desktops/gnome/extensions/clipboard-indicator/default.nix
> @@ -1,24 +1,26 @@
> [...]
> -    mkdir -p $out/share/gnome-shell/extensions/${uuid}
> -    cp -r * $out/share/gnome-shell/extensions/${uuid}
> -    runHook postInstall
> -  '';
> +  nativeBuildInputs = [
> +    gettext
> +    glib
> +  ];

Those look suspicious. You are sure binaries from there are executed?
