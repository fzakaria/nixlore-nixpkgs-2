From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xpipe: init at 1.7.3
Date: Mon, 16 Oct 2023 11:27:08 +0000
Message-ID: <259855.rc1360513866@nixpkgs.nixlore.dev>
In-Reply-To: <259855.rc1360500153@nixpkgs.nixlore.dev>
References: <259855@nixpkgs.nixlore.dev> <259855.rc1360500153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259855#discussion_r1360513866
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/xpipe/default.nix b/pkgs/applications/networking/xpipe/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    mkdir -p $out/opt/$pkg
> +    cp -r ./ $out/opt/$pkg
> +
> +    mkdir -p "$out/usr/bin"
> +    ln -s "$out/opt/$pkg/cli/bin/xpipe" "$out/usr/bin/$pkg"
> +
> +    mkdir -p "$out/usr/share/applications"
> +    cp -r "${desktopItem}/share/applications/" "$out/usr/share/"

Oh right! No, not really. But I also see that most packages doesn't do that - they install the icons into `$out/share/icons/hicolor/<resolution>/`, and just specify `icon = "xpipe";` (for `xpipe.png`). Replacing `Exec` is not necessary either, as the binary will exist in the `$PATH` of the user.

Have a look at https://discourse.nixos.org/t/what-is-the-recommended-use-of-makedesktopitem-how-to-setup-the-icon-correctly/13388/6, and maybe grep around nixpkgs a bit to see how others are using `makeDesktopItem`.
