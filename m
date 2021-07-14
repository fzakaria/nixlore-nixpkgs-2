From: "maxhille" <maxhille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] aether: init at 2.0.0-dev.15
Date: Wed, 14 Jul 2021 08:54:49 +0000
Message-ID: <130105.rc669422668@nixpkgs.nixlore.dev>
In-Reply-To: <130105.rc668899827@nixpkgs.nixlore.dev>
References: <130105@nixpkgs.nixlore.dev> <130105.rc668899827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130105#discussion_r669422668
X-GitHub-Login: maxhille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/aether/default.nix b/pkgs/applications/networking/aether/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +    # Without || true the install would fail on case-insensitive filesystems
> +    ln -s $out/opt/${binaryName}/${binaryName} $out/bin/${lib.strings.toLower binaryName} || true
> +    ln -s $out/opt/${binaryName}/aether.png $out/share/pixmaps/${pname}.png
> +
> +    ln -s "${desktopItem}/share/applications" $out/share/
> +  '';
> +
> +  desktopItem = makeDesktopItem {

I addressed this, please resolve if you are fine with it.
