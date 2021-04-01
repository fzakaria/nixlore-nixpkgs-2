From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wezterm: unstable-2020-11-22 -> 20210314 (+ fix build)
Date: Thu, 01 Apr 2021 07:54:15 +0000
Message-ID: <118208.rc605449104@nixpkgs.nixlore.dev>
In-Reply-To: <118208.patch.a9a45ff7cc4b@nixpkgs.nixlore.dev>
References: <118208@nixpkgs.nixlore.dev> <118208.patch.a9a45ff7cc4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118208#discussion_r605449104
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -77,21 +79,17 @@ rustPlatform.buildRustPackage {
> [...]
>    buildInputs = runtimeDeps;
>  
> -  installPhase = "" + lib.optionalString stdenv.isLinux ''
> +  preFixup = "" + lib.optionalString stdenv.isLinux ''
>      for artifact in wezterm wezterm-gui wezterm-mux-server strip-ansi-escapes; do
> -      patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $releaseDir/$artifact
> -      install -D $releaseDir/$artifact -t $out/bin
> +      patchelf --set-rpath "${lib.makeLibraryPath runtimeDeps}" $out/bin/$artifact

releaseDir was no longer set, so I changed it to `preFixup`.
