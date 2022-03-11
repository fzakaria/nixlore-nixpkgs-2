From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avahi: patch segfault on resolving .local addresses
Date: Fri, 11 Mar 2022 12:02:10 +0000
Message-ID: <163549.rc824652261@nixpkgs.nixlore.dev>
In-Reply-To: <163549.patch.0d4f8a630c95@nixpkgs.nixlore.dev>
References: <163549@nixpkgs.nixlore.dev> <163549.patch.0d4f8a630c95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163549#discussion_r824652261
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/avahi/default.nix b/pkgs/development/libraries/avahi/default.nix
> @@ -33,6 +33,10 @@ stdenv.mkDerivation rec {
>  
>    patches = [
>      ./no-mkdir-localstatedir.patch
> +    (fetchurl {

This is a generated patch so `fetchpatch` needs to be used.

Also it is better to use `https://github.com/lathiat/avahi/commit/9d31939e55280a733d930b15ac9e4dda4497680c.patch` URL, since it is easier to find the corresponding commit and view it on GitHub that way.
