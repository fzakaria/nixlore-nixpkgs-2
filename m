From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alsa-scarlett-gui: fixed desktop entry
Date: Tue, 01 Aug 2023 11:25:43 +0000
Message-ID: <245260.rc1280488044@nixpkgs.nixlore.dev>
In-Reply-To: <245260.patch.6966289136de@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev> <245260.patch.6966289136de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260#discussion_r1280488044
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
> @@ -24,6 +24,10 @@ stdenv.mkDerivation rec {
>    sourceRoot = "source/src";
>    nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
>    buildInputs = [ gtk4 alsa-lib ];
> +  postInstall = ''
> +      substituteInPlace $out/share/applications/vu.b4.${pname}.desktop \
> +        --replace "Exec=/bin/alsa-scarlett-gui" "Exec=$out/bin/${pname}"

Intendation is not matching 2 spaces which is written in our contributing guide and also we shouldn't substitute pname wherever possible
