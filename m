From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.clipboard-indicator: 37 -> 38
Date: Sat, 15 May 2021 15:24:57 +0000
Message-ID: <123096.rc632972764@nixpkgs.nixlore.dev>
In-Reply-To: <123096.patch.3210c41ee3ef@nixpkgs.nixlore.dev>
References: <123096@nixpkgs.nixlore.dev> <123096.patch.3210c41ee3ef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123096#discussion_r632972764
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome/extensions/clipboard-indicator/default.nix b/pkgs/desktops/gnome/extensions/clipboard-indicator/default.nix
> @@ -1,18 +1,23 @@
> [...]
>    uuid = "clipboard-indicator@tudmotu.com";
>  
> +  nativeBuildInputs = [
> +    gettext
> +    glib
> +  ];
> +
>    installPhase = ''

A makefile has been added so you can now replace the `installPhase` by 

```nix
makeFlags = [
  "INSTALLPATH=${placeholder "out"}/share/gnome-shell/extensions/${uuid}/"
];
```
