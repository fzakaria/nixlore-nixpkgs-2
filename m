From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Electron player: init at 2.0.8
Date: Wed, 26 Aug 2020 06:24:31 +0000
Message-ID: <96253.rc477061377@nixpkgs.nixlore.dev>
In-Reply-To: <96253.patch.d8f5a66b0c72@nixpkgs.nixlore.dev>
References: <96253@nixpkgs.nixlore.dev> <96253.patch.d8f5a66b0c72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96253#discussion_r477061377
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/electronplayer/electronplayer.nix b/pkgs/applications/video/electronplayer/electronplayer.nix
> @@ -0,0 +1,32 @@
> +{ appimageTools, stdenv, fetchurl }:
> +let
> +  pname = "electronplayer";
> +  version = "2.0.8";
> +  name = "${pname}-${version}";
> +
> +  src = fetchurl {
> +    url = "https://github.com/oscartbeaumont/ElectronPlayer/releases/download/v${version}-rc4/${name}.AppImage";

weird, that rc4 is part of the url, although this is a stable release. But seems to be an upstream issue. This will probably change on the next stable release and the rc4 should be removed here then. Maybe you can add a comment explaining that?
