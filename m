From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netatalk: FreeBSD patchset 3.1.13_3, critical fix
Date: Tue, 01 Nov 2022 22:31:13 +0000
Message-ID: <196933.rc1010962219@nixpkgs.nixlore.dev>
In-Reply-To: <196933.patch.9e308ad4ea67@nixpkgs.nixlore.dev>
References: <196933@nixpkgs.nixlore.dev> <196933.patch.9e308ad4ea67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196933#discussion_r1010962219
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/netatalk/default.nix b/pkgs/tools/filesystems/netatalk/default.nix
> @@ -17,12 +18,86 @@ stdenv.mkDerivation rec {
> [...]
> +  ];
> +
> +  postPatch = ''
> +    # freeBSD patches are -p0
> +    for i in $freeBSDPatches ; do
> +      patch -p0 < $i
> +    done
> +  '';

This can be done in fetchpatch and should be done there.
