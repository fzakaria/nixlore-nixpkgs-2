From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notable: add seccomp-fix for AppImage
Date: Sun, 26 Mar 2023 23:38:15 +0000
Message-ID: <220154.rc1148674260@nixpkgs.nixlore.dev>
In-Reply-To: <220154.rc1130178790@nixpkgs.nixlore.dev>
References: <220154@nixpkgs.nixlore.dev> <220154.rc1130178790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220154#discussion_r1148674260
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/notable/default.nix b/pkgs/applications/misc/notable/default.nix
> @@ -34,6 +34,9 @@ appimageTools.wrapType2 rec {
>        $out/share/icons/hicolor/1024x1024/apps/notable.png
>      substituteInPlace $out/share/applications/notable.desktop \
>        --replace 'Exec=AppRun' 'Exec=${pname}'
> +    source "${makeWrapper}/nix-support/setup-hook"

Then we should add that if it is required to make this a little bit nicer
