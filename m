From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] joplin-desktop: Add support for `NIXOS_OZONE_WL`
Date: Fri, 14 Apr 2023 04:51:13 +0000
Message-ID: <226102.rc1166274573@nixpkgs.nixlore.dev>
In-Reply-To: <226102.rc1166273640@nixpkgs.nixlore.dev>
References: <226102@nixpkgs.nixlore.dev> <226102.rc1166273640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226102#discussion_r1166274573
X-GitHub-Login: Enzime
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

The flags depend on the Electron version used, I tested it with those flags but Joplin just crashes
