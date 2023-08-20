From: "ashleyghooper" <ashleyghooper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] etlegacy: fix and refactor
Date: Sun, 20 Aug 2023 08:40:02 +0000
Message-ID: <250249.rc1299335948@nixpkgs.nixlore.dev>
In-Reply-To: <250249.patch.2836fd6fce60@nixpkgs.nixlore.dev>
References: <250249@nixpkgs.nixlore.dev> <250249.patch.2836fd6fce60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250249#discussion_r1299335948
X-GitHub-Login: ashleyghooper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/etlegacy/default.nix b/pkgs/games/etlegacy/default.nix
> @@ -1,138 +1,134 @@
> [...]
> +    ln -s ${pak0} $out/lib/etlegacy/etmain/pak0.pk3
> +    ln -s ${pak1} $out/lib/etlegacy/etmain/pak1.pk3
> +    ln -s ${pak2} $out/lib/etlegacy/etmain/pak2.pk3
> +
> +    makeWrapper $out/lib/etlegacy/etl.* $out/bin/etl
> +    makeWrapper $out/lib/etlegacy/etlded.* $out/bin/etlded
> +
> +    rm -rf $out/share/applications/com.etlegacy.ETLegacy.x86_64.desktop

As an ET fan, you're probably aware that most ET mods don't run on the 64-bit version. Ergo, many people, including myself, want to run the 32-bit version. The change to `postInstall` would result in duplicate desktop files for anybody running versions other than the `x86_64` version.

Also, just `rm` (without `-rf` would be enough here, since we're just removing a single file). :)
