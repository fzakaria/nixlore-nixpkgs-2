From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wl-clipboard: fix image data mime type detection
Date: Wed, 06 Sep 2023 00:03:55 +0000
Message-ID: <251474.rc1316536725@nixpkgs.nixlore.dev>
In-Reply-To: <251474.rc1313661173@nixpkgs.nixlore.dev>
References: <251474@nixpkgs.nixlore.dev> <251474.rc1313661173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251474#discussion_r1316536725
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wl-clipboard/default.nix b/pkgs/tools/wayland/wl-clipboard/default.nix
> @@ -21,18 +23,24 @@ stdenv.mkDerivation rec {
> [...]
>    mesonFlags = [
>      "-Dfishcompletiondir=share/fish/vendor_completions.d"
>    ];
>  
> +  # Fix for https://github.com/NixOS/nixpkgs/issues/251261
> +  postInstall = ''
> +    wrapProgram $out/bin/wl-copy \
> +      --suffix PATH : ${xdg-utils}/bin/xdg-mime

fixed in https://github.com/NixOS/nixpkgs/pull/251474/commits/d4ef31fc1464d1f806aaa329b8c000e586867d9c
