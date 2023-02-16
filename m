From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xemu: init at 0.7.84
Date: Thu, 16 Feb 2023 01:02:41 +0000
Message-ID: <216528.rc1107900706@nixpkgs.nixlore.dev>
In-Reply-To: <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
References: <216528@nixpkgs.nixlore.dev> <216528.patch.379bb7c2afe2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216528#discussion_r1107900706
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/xemu/default.nix b/pkgs/applications/emulators/xemu/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +  buildFlags = [ "qemu-system-i386" ];
> +
> +  preConfigure = ''
> +    patchShebangs . >/dev/null
> +    configureFlagsArray+=("--extra-cflags=-DXBOX=1 -Wno-error=redundant-decls")
> +    substituteInPlace ./scripts/xemu-version.sh \
> +      --replace 'date -u' "date -d @$SOURCE_DATE_EPOCH '+%Y-%m-%d %H:%M:%S'"
> +    # If the versions can't be obtained through git, the build process tries to run `XEMU_COMMIT=$(cat XEMU_COMMIT)` (and similar)

enclose this in 80-column limit
