From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: fix running wayland firefox built with LTO and some miscellaneous improvements
Date: Sat, 12 Dec 2020 12:55:00 +0000
Message-ID: <106617.rc541571034@nixpkgs.nixlore.dev>
In-Reply-To: <106617.patch.dbe008a52a25@nixpkgs.nixlore.dev>
References: <106617@nixpkgs.nixlore.dev> <106617.patch.dbe008a52a25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106617#discussion_r541571034
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -341,14 +341,6 @@ buildStdenv.mkDerivation ({
>      gappsWrapperArgs+=(--argv0 "$out/bin/.${binaryName}-wrapped")
>    '';
>  
> -  postFixup = lib.optionalString buildStdenv.isLinux ''

Does this break executing firefox without the wrapper? If so this sound wrong. I've never really used the wrapper much...
