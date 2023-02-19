From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xemu: cosmetic rewrite
Date: Sun, 19 Feb 2023 13:51:24 +0000
Message-ID: <216913.rc1111240855@nixpkgs.nixlore.dev>
In-Reply-To: <216913.patch.31b278f6ade7@nixpkgs.nixlore.dev>
References: <216913@nixpkgs.nixlore.dev> <216913.patch.31b278f6ade7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216913#discussion_r1111240855
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -112,12 +115,12 @@ stdenv.mkDerivation rec {
> [...]
> -      cp ../ui/icons/xemu_$RES.png $out/share/icons/hicolor/$RES/apps/xemu.png
> -    done
> +  ''
> +  + (lib.concatMapStringsSep "\n"
> +    (res:
> +      "install -Dm644 -T ../ui/icons/xemu_${res}.png $out/share/icons/hicolor/${res}/apps/xemu.png")
> +    [ "16x16" "24x24" "32x32" "48x48" "128x128" "256x256" "512x512" ])
> +  + ''

we really don't see the point of doing this, it's purely extra cost at eval and breaks with a pattern that most (all?) other derivations use to install these icons. going for `install` is good, but the for loop should stay for consistency with other packages.

apart from that, liking the changes!
