From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] droidcam: create desktop item
Date: Fri, 18 Feb 2022 17:00:34 +0000
Message-ID: <160576.rc810182665@nixpkgs.nixlore.dev>
In-Reply-To: <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
References: <160576@nixpkgs.nixlore.dev> <160576.patch.c6f4d0b90baa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160576#discussion_r810182665
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/droidcam/default.nix b/pkgs/applications/video/droidcam/default.nix
> @@ -30,7 +30,10 @@ stdenv.mkDerivation rec {
>  
>    postPatch = ''
>      substituteInPlace src/droidcam.c \
> -      --replace "/opt/droidcam-icon.png" "$out/share/icons/hicolor/droidcam.png"
> +      --replace "/opt/droidcam-icon.png" "$out/share/icons/hicolor/96x96/apps/droidcam.png"
> +    substituteInPlace droidcam.desktop \
> +      --replace "/opt/droidcam-icon.png" "droidcam.png" \

You should also drop the png extension.
