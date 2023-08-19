From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] goxlr-utility: init at 0.12.6 (fixes #243701)
Date: Sat, 19 Aug 2023 11:51:28 +0000
Message-ID: <249860.rc1299176946@nixpkgs.nixlore.dev>
In-Reply-To: <249860.rc1299175049@nixpkgs.nixlore.dev>
References: <249860@nixpkgs.nixlore.dev> <249860.rc1299175049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249860#discussion_r1299176946
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/audio/goxlr-utility/default.nix b/pkgs/tools/audio/goxlr-utility/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +  postInstall = ''
> +    install -Dm644 "50-goxlr.rules" "$out/etc/udev/rules.d/50-goxlr.rules"
> +
> +    install -Dm644 "daemon/resources/goxlr-utility.png" "$out/share/icons/hicolor/48x48/apps/goxlr-utility.png"
> +    install -Dm644 "daemon/resources/goxlr-utility.svg" "$out/share/icons/hicolor/scalable/apps/goxlr-utility.svg"
> +    install -Dm644 "daemon/resources/goxlr-utility-large.png" "$out/share/pixmaps/goxlr-utility.png"
> +    install -Dm644 "daemon/resources/goxlr-utility.desktop" "$out/share/applications/goxlr-utility.desktop"
> +    sed -i -e "s#/usr/bin#$out/bin#g" -e "s#goxlr-launcher#goxlr-daemon#" "$out/share/applications/goxlr-utility.desktop"

> Yup, and also makes it compatible with BSD tooling as the BSD sed at least used to require `-i ""` instead of plain `-i`

I don't think that matters inside the Nix sandbox :).
