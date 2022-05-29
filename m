From: "klemensn" <klemensn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbittorrent: Wrap once, python is optional
Date: Sun, 29 May 2022 23:12:46 +0000
Message-ID: <175089.rc884336871@nixpkgs.nixlore.dev>
In-Reply-To: <175089.rc884336411@nixpkgs.nixlore.dev>
References: <175089@nixpkgs.nixlore.dev> <175089.rc884336411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175089#discussion_r884336871
X-GitHub-Login: klemensn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/p2p/qbittorrent/default.nix b/pkgs/applications/networking/p2p/qbittorrent/default.nix
> @@ -40,11 +40,7 @@ mkDerivation rec {
> [...]
>      ++ optional debugSupport "--enable-debug";
>  
> -  postInstall = "wrapProgram $out/bin/${
> -    if guiSupport
> -    then "qbittorrent"
> -    else "qbittorrent-nox"
> -  } --prefix PATH : ${makeBinPath [ python3 ]}";
> +  qtWrapperArgs = optional trackerSearch "--prefix PATH : ${makeBinPath [ python3 ]}";

> I think we want to do that as a bash variable and export that in preFixup IIRC.

Why?

I did as `doc/languages-frameworks/qt.section.md` suggests.
