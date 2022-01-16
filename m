From: "wentasah" <wentasah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] auto-multiple-choice: add OpenOfficeOODoc perl module as dependency
Date: Sun, 16 Jan 2022 15:15:34 +0000
Message-ID: <155116.rc785455719@nixpkgs.nixlore.dev>
In-Reply-To: <155116.rc785416265@nixpkgs.nixlore.dev>
References: <155116@nixpkgs.nixlore.dev> <155116.rc785416265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155116#discussion_r785455719
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/auto-multiple-choice/default.nix b/pkgs/applications/misc/auto-multiple-choice/default.nix
> @@ -75,10 +75,12 @@ stdenv.mkDerivation rec {
> [...]
>        Gtk3
>        LocaleGettext
> +      OpenOfficeOODoc
>        PerlMagick
>        TextCSV
>        XMLParser
>        XMLSimple
> +      XMLTwig

Yes, this is a dependency of OODoc. I wrote in the commit message that it doesn't work without it. Based on your comment, I looked at how pulling of transitive dependencies works for Perl and it seem that we should use `makeFullPerlPath` instead of `makePerlPath`. I've pushed an updated commit with this change.
