From: "inyourfoss" <inyourfoss@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] alsa-scarlett-gui: fixed desktop entry
Date: Sat, 29 Jul 2023 15:17:01 +0000
Message-ID: <245260.rc1278313118@nixpkgs.nixlore.dev>
In-Reply-To: <245260.rc1273565089@nixpkgs.nixlore.dev>
References: <245260@nixpkgs.nixlore.dev> <245260.rc1273565089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245260#discussion_r1278313118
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

I will test if the tryexec key can be removed and report back.

Just to summarize: The most preferred way would be to use substituteInPlace to substitute the line with the Exec key exactly and replace that with the desired line?
And how would I go about applying the changes? A new PR?

EDIT: 
TryExec could be removed without compromising funcitonality. So I removed it in the newest commit ef76346c3f74aa58b521372f9fe1cdab9f78137c.
For more details view my comment below.
