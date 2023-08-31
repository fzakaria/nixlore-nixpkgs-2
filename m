From: "hexchen" <hexchen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Init Blackmagic Decklink driver at 12.5
Date: Thu, 31 Aug 2023 14:45:24 +0000
Message-ID: <247042.rc1311747183@nixpkgs.nixlore.dev>
In-Reply-To: <247042.rc1306555090@nixpkgs.nixlore.dev>
References: <247042@nixpkgs.nixlore.dev> <247042.rc1306555090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247042#discussion_r1311747183
X-GitHub-Login: hexchen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/blackmagic-desktop-video/default.nix b/pkgs/tools/video/blackmagic-desktop-video/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +      "$RESOLVEURL" \
> +      > $out
> +  '';
> +
> +  setSourceRoot = ''
> +    tar xf Blackmagic_Desktop_Video_Linux_${lib.versions.majorMinor version}/other/x86_64/desktopvideo-${version}-x86_64.tar.gz
> +    sourceRoot=$NIX_BUILD_TOP/desktopvideo-${version}-x86_64
> +  '';

Hmm, unsure whether that is the right thing to do. Woodpecker is all normal packages; whereas the decklink driver consists of a kernel module and a support application (well, technically some desktop applications as well, but I have yet to get them running on NixOS and they're not required to get the capture card working).
