From: "EmilioPeJu" <EmilioPeJu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] fontdir: Consider scalable fonts in index fonts.dir
Date: Tue, 01 Sep 2020 15:01:12 +0000
Message-ID: <96697.rc481206620@nixpkgs.nixlore.dev>
In-Reply-To: <96697.rc481196967@nixpkgs.nixlore.dev>
References: <96697@nixpkgs.nixlore.dev> <96697.rc481196967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96697#discussion_r481206620
X-GitHub-Login: EmilioPeJu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontdir.nix b/nixos/modules/config/fonts/fontdir.nix
> @@ -10,6 +10,9 @@ let
>      find ${toString config.fonts.fonts} -regex "$font_regexp" \
>        -exec ln -sf -t "$out/share/X11/fonts" '{}' \;
>      cd "$out/share/X11/fonts"
> +    ${if config.fonts.fontDir.decompressFonts then ''

Fixed, thanks for letting me know about that function
