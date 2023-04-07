From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] logseq: add NIXOS_OZONE_WL check
Date: Fri, 07 Apr 2023 23:10:27 +0000
Message-ID: <203828.rc1161018340@nixpkgs.nixlore.dev>
In-Reply-To: <203828.patch.ffbea7a3d963@nixpkgs.nixlore.dev>
References: <203828@nixpkgs.nixlore.dev> <203828.patch.ffbea7a3d963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203828#discussion_r1161018340
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/logseq/default.nix b/pkgs/applications/misc/logseq/default.nix
> @@ -44,7 +44,8 @@ stdenv.mkDerivation rec {
>      # set the env "LOCAL_GIT_DIRECTORY" for dugite so that we can use the git in nixpkgs
>      makeWrapper ${electron}/bin/electron $out/bin/${pname} \
>        --set "LOCAL_GIT_DIRECTORY" ${git} \
> -      --add-flags $out/share/${pname}/resources/app
> +      --add-flags $out/share/${pname}/resources/app \
> +      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}"

grepping for `add-flags.+NIXOS_OZON` this is more commonly used nowadays

```suggestion
      --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
```
