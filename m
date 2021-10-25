From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ZTS: init zfs test suite nixos tests (WIP)
Date: Mon, 25 Oct 2021 17:49:13 +0000
Message-ID: <110873.rc735829562@nixpkgs.nixlore.dev>
In-Reply-To: <110873.rc694217679@nixpkgs.nixlore.dev>
References: <110873@nixpkgs.nixlore.dev> <110873.rc694217679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110873#discussion_r735829562
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -88,6 +96,36 @@ let
> [...]
> +        substituteInPlace scripts/common.sh.in \
> +          --replace 'export ZTS_DIR=' 'export ZTS_DIR=${placeholder "out"}/share/zfs #' \
> +          --replace 'export SCRIPT_DIR=' 'export SCRIPT_DIR=${placeholder "out"}/share/zfs #' \
> +          --replace 'export ZDB=' 'export ZDB=${placeholder "out"}/bin/zdb #' \
> +          --replace 'export ZFS=' 'export ZFS=${placeholder "out"}/bin/zfs #' \
> +          --replace 'export ZPOOL=' 'export ZPOOL=${placeholder "out"}/bin/zpool #' \
> +          --replace 'export ZTEST=' 'export ZTEST=${placeholder "out"}/bin/ztest #' \
> +          --replace 'export ZFS_SH=' 'export ZFS_SH=${placeholder "out"}/share/zfs/zfs.sh #'

Hmm, the PATH is being modified when these tests are run, which is slighly hocus-pocus to me.
