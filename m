From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] edac-utils: unstable-2015-01-07 -> unstable-2023-01-30
Date: Sun, 05 May 2024 15:08:09 +0000
Message-ID: <234603.rc1590336808@nixpkgs.nixlore.dev>
In-Reply-To: <234603.patch.a2c17aa5d1fd@nixpkgs.nixlore.dev>
References: <234603@nixpkgs.nixlore.dev> <234603.patch.a2c17aa5d1fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234603#discussion_r1590336808
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/edac-utils/default.nix b/pkgs/os-specific/linux/edac-utils/default.nix
> @@ -1,32 +1,47 @@
> [...]
> +  # store.
> +  patches = [ ./edac-ctl.patch ];
> +  postPatch = ''
> +    substituteInPlace src/util/edac-ctl.in \
> +      --subst-var-by dmidecode ${lib.getExe' dmidecode "dmidecode"} \
> +      --subst-var-by modprobe ${lib.getExe' kmod "modprobe"} \
> +      --replace '"$sysconfdir/edac/labels.d"' '"/etc/edac/labels.d"' \
> +      --replace '"$sysconfdir/edac/mainboard"' '"/etc/edac/mainboard"'

Would it make sense to use `--replace-fail` here? Then we would notice when the upstream changes to that this no longer works.
