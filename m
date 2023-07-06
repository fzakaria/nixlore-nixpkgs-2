From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] oddjob: init at 0.34.7
Date: Thu, 06 Jul 2023 23:15:26 +0000
Message-ID: <241974.rc1255013522@nixpkgs.nixlore.dev>
In-Reply-To: <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
References: <241974@nixpkgs.nixlore.dev> <241974.patch.6bc52c386fe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241974#discussion_r1255013522
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/oddjob/default.nix b/pkgs/os-specific/linux/oddjob/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    "--sysconfdir=${placeholder "out"}/etc"
> +    "--with-selinux-acls=no"
> +    "--with-selinux-labels=no"
> +    "--disable-systemd"
> +  ];
> +
> +  postConfigure = ''
> +    substituteInPlace src/oddjobd.c --replace "globals.selinux_enabled" "FALSE"

```suggestion
    substituteInPlace src/oddjobd.c \
      --replace "globals.selinux_enabled" "FALSE"
```
