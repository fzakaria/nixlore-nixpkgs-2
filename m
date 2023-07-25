From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alsa-scarlett-gui: fixed desktop entry
Date: Tue, 25 Jul 2023 13:40:52 +0000
Message-ID: <245260.rc1273565089@nixpkgs.nixlore.dev>
In-Reply-To: <245260.patch.6966289136de@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev> <245260.patch.6966289136de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260#discussion_r1273565089
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/alsa-scarlett-gui/default.nix b/pkgs/applications/audio/alsa-scarlett-gui/default.nix
> @@ -24,6 +24,9 @@ stdenv.mkDerivation rec {
>    sourceRoot = "source/src";
>    nativeBuildInputs = [ pkg-config wrapGAppsHook4 ];
>    buildInputs = [ gtk4 alsa-lib ];
> +  postInstall = ''
> +      sed -Ei "s/(Exec\s?=\s?).*/\1alsa-scarlett-gui\nTryExec=alsa-scarlett-gui/" $out/share/applications/vu.b4.${pname}.desktop

From what I remember, can't find the exact comment in one of my MR/or where I participated substituteInPlace is preferred over sed, but will leave it to the merger if it's needed as I don't have merge permissions ✌🏻
