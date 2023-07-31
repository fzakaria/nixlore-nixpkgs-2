From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alsa-scarlett-gui: fixed desktop entry
Date: Mon, 31 Jul 2023 08:17:12 +0000
Message-ID: <245260.rc1278941902@nixpkgs.nixlore.dev>
In-Reply-To: <245260.patch.6966289136de@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev> <245260.patch.6966289136de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260#discussion_r1278941902
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
> @@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
>    sourceRoot = "source/src";
>    nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
>    buildInputs = [ gtk4 alsa-lib ];
> +  postInstall = ''
> +      substituteInPlace $out/share/applications/vu.b4.${pname}.desktop \
> +        --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/${pname}" \
> +        --replace "Icon=alsa-scarlett-gui" "Icon=${pname}"

This replaces "alsa-scarlett-gui" with "alsa-scarlett-gui"?
