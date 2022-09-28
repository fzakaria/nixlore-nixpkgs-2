From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unzip: fix 404'd patch url
Date: Wed, 28 Sep 2022 18:38:52 +0000
Message-ID: <193373.rc982745123@nixpkgs.nixlore.dev>
In-Reply-To: <193373.rc982742876@nixpkgs.nixlore.dev>
References: <193373@nixpkgs.nixlore.dev> <193373.rc982742876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193373#discussion_r982745123
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unzip/default.nix b/pkgs/tools/archivers/unzip/default.nix
> @@ -43,7 +43,12 @@ stdenv.mkDerivation rec {
>        sha256 = "1jvs7dkdqs97qnsqc6hk088alhv8j4c638k65dbib9chh40jd7pf";
>      })
>      (fetchurl {
> -      url = "https://sources.debian.org/data/main/u/unzip/6.0-26/debian/patches/06-initialize-the-symlink-flag.patch";
> +      urls = [
> +        # original link (dead):
> +        "https://sources.debian.org/data/main/u/unzip/6.0-26/debian/patches/06-initialize-the-symlink-flag.patch"

I made this choice to cater to some of a more security-concerned crowd at the cost of making an extra request.
