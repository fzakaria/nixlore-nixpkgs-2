From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Tue, 07 Jun 2022 14:44:29 +0000
Message-ID: <126481.rc891327220@nixpkgs.nixlore.dev>
In-Reply-To: <126481.rc889680715@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.rc889680715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r891327220
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/backup/timeshift/unwrapped.nix b/pkgs/applications/backup/timeshift/unwrapped.nix
> @@ -0,0 +1,75 @@
> [...]
> +  ];
> +
> +  postPatch = ''
> +    find ./src -mindepth 1 -name "*.vala" -type f -exec sed -i 's/"\/sbin\/blkid"/"blkid"/g' {} \;
> +    substituteInPlace ./src/makefile \
> +        --replace "SHELL=/bin/bash" "SHELL=${bash}" \
> +        --replace "prefix=/usr" "prefix=$out" \
> +        --replace "sysconfdir=/etc" "sysconfdir=$out/etc"

`prefix` and `sysconfdir` are now overridden with `makeFlagsArray` (to prevent "$out" from being escaped). `SHELL` happens to be injected by Nixpkgs automatically.

As there are still quite a few hard-coded paths in the source code, we still need to fix them in the `postPatch` phase.

By the way, the /sbin/blkid part is rewritten with `substituteInPlace` in a while loop now. The correct blkid path is injected directly (instead of using the `blkid` command from the environment) as it would be run with root privileges.
