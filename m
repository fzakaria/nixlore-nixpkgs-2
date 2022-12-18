From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: Fix File Open Dialog
Date: Sun, 18 Dec 2022 17:04:00 +0000
Message-ID: <206580.rc1051636407@nixpkgs.nixlore.dev>
In-Reply-To: <206580.rc1051629461@nixpkgs.nixlore.dev>
References: <206580@nixpkgs.nixlore.dev> <206580.rc1051629461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206580#discussion_r1051636407
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -169,6 +169,7 @@ stdenv.mkDerivation rec {
>  
>    # Wrap manually
>    dontWrapQtApps = true;

this is necessary.  If removed the following error appears:
```
qmakePrePhase
qtPreHook
Error: wrapQtAppsHook is not used, and dontWrapQtApps is not set.
```
