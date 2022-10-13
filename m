From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] netatalk 3.1.13 -> 3.1.13_3
Date: Thu, 13 Oct 2022 16:03:04 +0000
Message-ID: <193550.rc994845936@nixpkgs.nixlore.dev>
In-Reply-To: <193550.r1141097836@nixpkgs.nixlore.dev>
References: <193550@nixpkgs.nixlore.dev> <193550.r1141097836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193550#discussion_r994845936
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -22,6 +24,68 @@ stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  freeBSDPatches = [
> +    # https://bugs.freebsd.org/263123
> +    (fetchpatch {
> +      name = "patch-etc_afpd_directory.c";
> +      url = "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-etc_afpd_directory.c";
> +      sha256 = "03zgijjaxpqdsrhavmsingx7i8a5v5869nqxrxyczkzknr20fw55";

The hashes seem to fail the fetch (posted as a build review failure).
