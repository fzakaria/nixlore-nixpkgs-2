From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 22.06.1
Date: Sun, 05 Jun 2022 11:14:14 +0000
Message-ID: <126481.rc889680715@nixpkgs.nixlore.dev>
In-Reply-To: <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
References: <126481@nixpkgs.nixlore.dev> <126481.patch.c7cb6f953936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126481#discussion_r889680715
X-GitHub-Login: SuperSandro2000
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

Could we overwrite this with makeFlags? Maybe a bit nicer than patching.
