From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: Add support for `NIXOS_OZONE_WL`
Date: Fri, 14 Apr 2023 04:49:05 +0000
Message-ID: <226102.rc1166273640@nixpkgs.nixlore.dev>
In-Reply-To: <226102.patch.7b4a3549ec7c@nixpkgs.nixlore.dev>
References: <226102@nixpkgs.nixlore.dev> <226102.patch.7b4a3549ec7c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226102#discussion_r1166273640
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/joplin-desktop/default.nix b/pkgs/applications/misc/joplin-desktop/default.nix
> @@ -51,6 +51,9 @@ let
>      extraPkgs = appimageTools.defaultFhsEnvArgs.multiPkgs;
>      extraInstallCommands = ''
>        mv $out/bin/{${name},${pname}}
> +      source "${makeWrapper}/nix-support/setup-hook"
> +      wrapProgram $out/bin/${pname} \
> +        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform=wayland}}"

> grepping for add-flags.+NIXOS_OZON this is more commonly used nowadays

https://github.com/NixOS/nixpkgs/pull/203828#discussion_r1161018340

```suggestion
        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}"
```
