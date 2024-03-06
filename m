From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sasquatch: 4.4 -> 4.5.1-1
Date: Wed, 06 Mar 2024 23:59:42 +0000
Message-ID: <219169.rc1515301979@nixpkgs.nixlore.dev>
In-Reply-To: <219169.patch.17fb7dfa72b5@nixpkgs.nixlore.dev>
References: <219169@nixpkgs.nixlore.dev> <219169.patch.17fb7dfa72b5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219169#discussion_r1515301979
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/sasquatch/default.nix b/pkgs/tools/filesystems/sasquatch/default.nix
> @@ -1,76 +1,65 @@
> [...]
> -      sha256 = "x+PuPYGD4Pd0fcJtlLWByGy/nggsmZkxwSXxJfPvUgo=";
> -    } + "/patches/patch0.txt";
> -in
> -stdenv.mkDerivation rec {
> -  pname = "sasquatch";
> -  version = "4.4";
> +  drv = stdenv.mkDerivation rec {
> +    pname = "sasquatch${lib.optionalString bigEndian "-v4be"}";

This repeats the version number (v4), that's already appended to pname, so the full name would be `sasquatch-v4be-4.5.1-4`. Perhaps it should just be `sasquatch-be`?
