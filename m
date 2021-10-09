From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tutanota-desktop: install from release tarball
Date: Sat, 09 Oct 2021 09:35:53 +0000
Message-ID: <140921.rc725463259@nixpkgs.nixlore.dev>
In-Reply-To: <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
References: <140921@nixpkgs.nixlore.dev> <140921.patch.d148a3c59c8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140921#discussion_r725463259
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix b/pkgs/applications/networking/mailreaders/tutanota-desktop/default.nix
> @@ -1,28 +1,57 @@
> [...]
> +    mkdir -p $out/bin $out/opt/tutanota-desktop \
> +             $out/share/${pname} \
> +             $out/share/applications \
> +             $out/share/icons
> +
> +    cp -r ./* $out/opt/tutanota-desktop
> +    cp -a $out/opt/tutanota-desktop/{locales,resources} $out/share/${pname}
> +    cp -a ${desktopItem}/share/applications/* "$out/share/applications/${pname}.desktop"

Why is the `*` necessary?
