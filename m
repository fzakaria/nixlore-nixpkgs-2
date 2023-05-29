From: "e1mo" <e1mo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webalizer: 2.23-05 -> 2.23.08
Date: Mon, 29 May 2023 11:57:27 +0000
Message-ID: <233456.rc1209247733@nixpkgs.nixlore.dev>
In-Reply-To: <233456.patch.3456657a947a@nixpkgs.nixlore.dev>
References: <233456@nixpkgs.nixlore.dev> <233456.patch.3456657a947a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233456#discussion_r1209247733
X-GitHub-Login: e1mo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/webalizer/default.nix b/pkgs/tools/networking/webalizer/default.nix
> @@ -2,24 +2,26 @@
> [...]
> +    sha256 = "sha256-7a3bWqQcxKCBoVAOP6lmFdS0G8Eghrzt+ZOAGM557Y0=";
>    };
>  
>    # Workaround build failure on -fno-common toolchains:
>    #   ld: dns_resolv.o:(.bss+0x20): multiple definition of `system_info'; webalizer.o:(.bss+0x76e0): first defined here
>    env.NIX_CFLAGS_COMPILE = "-fcommon";
>  
> +  installFlags = [ "MANDIR=\${out}" ];

```suggestion
  installFlags = [ "MANDIR=\${out}/share/man/man1" ];
```

Without that change, the man files would just end up in the root of the built derivation and thus not in paths that are searched by `man`. The hardcoded man1 is needed since the installer doesn't create the category folders itself and it only contains *.1 man files.
