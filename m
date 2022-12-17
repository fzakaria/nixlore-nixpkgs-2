From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Sat, 17 Dec 2022 21:09:34 +0000
Message-ID: <206580.rc1051483550@nixpkgs.nixlore.dev>
In-Reply-To: <206580.rc1051442110@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev> <206580.rc1051442110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#discussion_r1051483550
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -71,7 +72,7 @@ stdenv.mkDerivation rec {
>      pkg-config
>      qmake
>      removeReferencesTo
> -    wrapQtAppsHook

Mmh.. 
I looked at the original fix to the problem at https://github.com/NixOS/nixpkgs/pull/162089 and there wasn't any `wrapQtAppsHook` in `nativeBuildInputs` either. But I guess it doesn't hurt adding it again. (But just for reference: It works just fine without it..)
