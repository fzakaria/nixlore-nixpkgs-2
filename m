From: "inyourfoss" <inyourfoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alsa-scarlett-gui: fixed desktop entry
Date: Wed, 26 Jul 2023 06:24:04 +0000
Message-ID: <245260.rc1274430437@nixpkgs.nixlore.dev>
In-Reply-To: <245260.rc1273565089@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev> <245260.rc1273565089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260#discussion_r1274430437
X-GitHub-Login: inyourfoss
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

Just to give my 2cents to what speaks for sed over substituteInPlace (as far a I could investigate):

First I think it is not that easily testable. Which you really need for non trivial stuff. sed is a standard unix tool which you can easily test for the correct result on every unix/linux command line.

Secondly you could only use substituteInPlace on the exact match of the entire line (as I could not find any documentation about pattern matching)  which means worst case you would have to change it in the default.nix on every release. sed matches the Line from "Exec=" to the end of the line (no matter what comes after  "Exec=") and replaces that. That should make it more resistant to changes later on.
