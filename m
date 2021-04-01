From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: unstable-2020-11-22 -> 20210314 (+ fix build)
Date: Thu, 01 Apr 2021 07:54:44 +0000
Message-ID: <118208.rc605449375@nixpkgs.nixlore.dev>
In-Reply-To: <118208.patch.a9a45ff7cc4b@nixpkgs.nixlore.dev>
References: <118208@nixpkgs.nixlore.dev> <118208.patch.a9a45ff7cc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118208#discussion_r605449375
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -77,21 +79,17 @@ rustPlatform.buildRustPackage {
> [...]
> -  cp $releaseDir/wezterm-gui "$OUT_APP"
> -  cp $releaseDir/strip-ansi-escapes "$OUT_APP"
> +    mkdir -p "$out/Applications"
> +    OUT_APP="$out/Applications/WezTerm.app"
> +    cp -r assets/macos/WezTerm.app "$OUT_APP"
> +    rm $OUT_APP/*.dylib
> +    cp -r assets/shell-integration/* "$OUT_APP"
> +    ln -s $out/bin/{wezterm,wezterm-mux-server,wezterm-gui,strip-ansi-escapes} "$OUT_APP"

It would be great if someone could test this part on macOS
