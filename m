From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: remove obsolete parallel building patch
Date: Thu, 21 Jan 2021 09:47:19 +0000
Message-ID: <110298.rc561735777@nixpkgs.nixlore.dev>
In-Reply-To: <110298.patch.f315259280b7@nixpkgs.nixlore.dev>
References: <110298@nixpkgs.nixlore.dev> <110298.patch.f315259280b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110298#discussion_r561735777
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/perl/default.nix b/pkgs/development/interpreters/perl/default.nix
> @@ -39,12 +39,6 @@ let
>          (if (versionOlder version "5.31.1") then ./no-sys-dirs-5.29.patch
>           else ./no-sys-dirs-5.31.patch)
>        ]
> -      ++ optional (versionOlder version "5.29.6")
> -        # Fix parallel building: https://rt.perl.org/Public/Bug/Display.html?id=132360
> -        (fetchurl {

Just a note for future additions of such patches: they should use fetchpatch instead of fetchurl.
