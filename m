From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sun, 10 Oct 2021 23:33:20 +0000
Message-ID: <140921.rc725717248@nixpkgs.nixlore.dev>
In-Reply-To: <140921.rc725678348@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.rc725678348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725717248
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +    cp -r $out/opt/tutanota-desktop/{locales,resources} $out/share/${pname}
> +    install -Dm444 ${desktopItem}/share/applications/${pname}.desktop -t "$out/share/applications/"
> +
> +    for icon_size in 64 512; do
> +      icon=resources/icons/icon/$icon_size.png
> +      path=$out/share/icons/hicolor/$icon_size'x'$icon_size/apps/${pname}.png
> +      install -Dm644 $icon $path
> +    done

Fixed
