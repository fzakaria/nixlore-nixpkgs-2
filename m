From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dpkg: fix paths and disable start-stop-daemon
Date: Thu, 17 Aug 2023 20:24:01 +0000
Message-ID: <249311.rc1297703329@nixpkgs.nixlore.dev>
In-Reply-To: <249311.patch.d64fc31d7e2e@nixpkgs.nixlore.dev>
References: <249311@nixpkgs.nixlore.dev> <249311.patch.d64fc31d7e2e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249311#discussion_r1297703329
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/dpkg/default.nix b/pkgs/tools/package-management/dpkg/default.nix
> @@ -52,7 +66,9 @@ stdenv.mkDerivation rec {
>         --replace '"debsig-verify"' \"$out/bin/debsig-verify\" \
>         --replace '"rm"' \"${coreutils}/bin/rm\" \
>         --replace '"cat"' \"${coreutils}/bin/cat\" \
> -       --replace '"diff"' \"${coreutils}/bin/diff\"
> +       --replace '"diff"' \"${diffutils}/bin/diff\"
> +    substituteInPlace src/main/help.c \
> +       --replace '"ldconfig"' \"${glibc.bin}/bin/ldconfig\"

Use `postPatch` instead of `patchPhase`.
