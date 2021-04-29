From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palemoon: 29.1.1 -> 29.2.0
Date: Thu, 29 Apr 2021 22:05:16 +0000
Message-ID: <120930.rc623433176@nixpkgs.nixlore.dev>
In-Reply-To: <120930.patch.668264d22037@nixpkgs.nixlore.dev>
References: <120930@nixpkgs.nixlore.dev> <120930.patch.668264d22037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120930#discussion_r623433176
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/palemoon/default.nix b/pkgs/applications/networking/browsers/palemoon/default.nix
> @@ -112,24 +170,42 @@ in stdenv.mkDerivation rec {
> [...]
>  
>    installPhase = ''
> +    runHook preInstall
> +
>      ./mach install
>  
>      # Fix missing icon due to wrong WMClass
> +    # TODO report upstream

I looked into this again. In its unpatched state the icon isn't missing on my system now, but Pantheon's dock gets confused by the WM_CLASS value. I dumped some test results on the forum, let's see if it gets fixed / any response: https://forum.palemoon.org/viewtopic.php?f=37&t=26746
