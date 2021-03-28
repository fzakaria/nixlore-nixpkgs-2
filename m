From: "bew" <bew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wezterm: add licenses, install extra files, and update to a revision of 20210314
Date: Sun, 28 Mar 2021 21:07:49 +0000
Message-ID: <106976.rc602932724@nixpkgs.nixlore.dev>
In-Reply-To: <106976.patch.9e3e14ffd1aa@nixpkgs.nixlore.dev>
References: <106976@nixpkgs.nixlore.dev> <106976.patch.9e3e14ffd1aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106976#discussion_r602932724
X-GitHub-Login: bew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -69,8 +71,15 @@ rustPlatform.buildRustPackage {
>    installPhase = ''
>      for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do
>        patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $releaseDir/$artifact
> -      install -D $releaseDir/$artifact -t $out/bin
> +      install -Dsm755 $releaseDir/$artifact $out/bin/$artifact
>      done
> +
> +    install -Dm644 assets/shell-integration/* -t $out/etc/profile.d

This shell integration is optional to use wezterm, if you put it in `$out/etc/profile.d` does it make it _always_ loaded ?
For example I don't want to load this when installing wezterm.
