From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: create desktop item
Date: Fri, 18 Feb 2022 09:25:28 +0000
Message-ID: <160576.rc809816276@nixpkgs.nixlore.dev>
In-Reply-To: <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
References: <160576@nixpkgs.nixlore.dev> <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160576#discussion_r809816276
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -30,7 +39,7 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace src/droidcam.c \
> -      --replace "/opt/droidcam-icon.png" "$out/share/icons/hicolor/droidcam.png"
> +      --replace "/opt/droidcam-icon.png" "$out/share/pixmaps/droidcam.png"

The correct location is `share/icons/hicolor/96x96/apps`, pixmaps is a [legacy fallback](https://specifications.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html#directory_layout).
