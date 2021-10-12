From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Tue, 12 Oct 2021 11:38:56 +0000
Message-ID: <140921.rc727049521@nixpkgs.nixlore.dev>
In-Reply-To: <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r727049521
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,54 @@
> [...]
> +
> +    cp -r ./ $out/opt/tutanota-desktop
> +    cp -r $out/opt/tutanota-desktop/{locales,resources} $out/share/tutanota-desktop
>  
> -  extraPkgs = pkgs: (appimageTools.defaultFhsEnvArgs.multiPkgs pkgs) ++ [ pkgs.libsecret ];
> +    for icon_size in 64 512; do
> +      icon=resources/icons/icon/$icon_size.png
> +      path=$out/share/icons/hicolor/$icon_size'x'$icon_size/apps/tutanota-desktop.png

```suggestion
      path="$out/share/icons/hicolor/${icon_size}x${icon_size}/apps/tutanota-desktop.png"
```
