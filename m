From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediaelch: switch from qt5 to qt6
Date: Sat, 03 Dec 2022 10:53:58 +0000
Message-ID: <202042.rc1038762839@nixpkgs.nixlore.dev>
In-Reply-To: <202042.rc1038401039@nixpkgs.nixlore.dev>
References: <202042@nixpkgs.nixlore.dev> <202042.rc1038401039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202042#discussion_r1038762839
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mediaelch/default.nix b/pkgs/applications/misc/mediaelch/default.nix
> @@ -28,20 +31,38 @@ mkDerivation rec {
> [...]
> +    qtwayland
>    ];
>  
>    postPatch = ''
> -    substituteInPlace MediaElch.pro --replace "/usr" "$out"
> +    substituteInPlace MediaElch.pro \
> +      --replace "/usr" "$out" \
> +      --replace "lrelease" "${lib.getDev qttools}/bin/lrelease"

thats exactly the cause, why I pinged you both. But If I execute it without the patching `lrelease`:
```
/nix/store/wlgj12rfhsrm5a0mixk2fsjgzcahykzd-qtbase-6.4.1-dev/libexec/rcc -name ui ui.qrc -o qrc_ui.cpp
/nix/store/wlgj12rfhsrm5a0mixk2fsjgzcahykzd-qtbase-6.4.1-dev/bin/lrelease data/i18n/MediaElch_cs_CZ.ts -qm .qm/MediaElch_cs_CZ.qm
/nix/store/dsd5gz46hdbdk2rfdimqddhq6m8m8fqs-bash-5.1-p16/bin/bash: line 1: /nix/store/wlgj12rfhsrm5a0mixk2fsjgzcahykzd-qtbase-6.4.1-dev/bin/lrelease: No such file or directory
make: *** [Makefile:2529: .qm/MediaElch_cs_CZ.qm] Error 127
```
