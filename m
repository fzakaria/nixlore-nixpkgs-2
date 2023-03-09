From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notable: add seccomp-fix for AppImage
Date: Thu, 09 Mar 2023 10:46:49 +0000
Message-ID: <220154.rc1130809793@nixpkgs.nixlore.dev>
In-Reply-To: <220154.rc1130178790@nixpkgs.nixlore.dev>
References: <220154@nixpkgs.nixlore.dev> <220154.rc1130178790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220154#discussion_r1130809793
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notable/default.nix b/pkgs/applications/misc/notable/default.nix
> @@ -34,6 +34,9 @@ appimageTools.wrapType2 rec {
>        $out/share/icons/hicolor/1024x1024/apps/notable.png
>      substituteInPlace $out/share/applications/notable.desktop \
>        --replace 'Exec=AppRun' 'Exec=${pname}'
> +    source "${makeWrapper}/nix-support/setup-hook"

`appimageTools.wrapType2` doesn't take a `nativeBuildInputs` argument
