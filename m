From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: FreeBSD patchset 3.1.13_3, critical fix
Date: Tue, 01 Nov 2022 22:31:30 +0000
Message-ID: <196933.rc1010962421@nixpkgs.nixlore.dev>
In-Reply-To: <196933.patch.9e308ad4ea67@nixpkgs.nixlore.dev>
References: <196933@nixpkgs.nixlore.dev> <196933.patch.9e308ad4ea67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196933#discussion_r1010962421
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -17,12 +18,86 @@ stdenv.mkDerivation rec {
> [...]
> +        "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_adouble_ad__open.c";
> +      sha256 = "sha256-uV4wwft2IH54+4k5YR+Gz/BpRZBanxX/Ukp8BkohInU=";
> +    })
> +    # https://bugs.freebsd.org/251203
> +    (fetchpatch {
> +      name = "patch-libatalk_vfs_extattr.c";
> +      url =
> +        "https://cgit.freebsd.org/ports/plain/net/netatalk3/files/patch-libatalk_vfs_extattr.c";

This line break makes the code pretty ugly.
