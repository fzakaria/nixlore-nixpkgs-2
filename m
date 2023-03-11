From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libxcrypt: Build only with strong hashes
Date: Sat, 11 Mar 2023 21:46:42 +0000
Message-ID: <220557.rc1133151743@nixpkgs.nixlore.dev>
In-Reply-To: <220557.patch.0d7cd6665206@nixpkgs.nixlore.dev>
References: <220557@nixpkgs.nixlore.dev> <220557.patch.0d7cd6665206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220557#discussion_r1133151743
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/users-groups.nix b/nixos/modules/config/users-groups.nix
> @@ -716,7 +716,8 @@ in {
>          let
>            sep = "\\$";
>            base64 = "[a-zA-Z0-9./]+";
> -          id = "[a-z0-9-]+";
> +          # must match the labels of hashes enabled in libxcrypt
> +          id = "(y|gy|7|2b|2y|2a|6)";

```
#name          h_prefix  nrbytes  flags
yescrypt       $y$       16       STRONG,DEFAULT,ALT,DEBIAN,FEDORA
gost_yescrypt  $gy$      16       STRONG,ALT
scrypt         $7$       16       STRONG
bcrypt         $2b$      16       STRONG,DEFAULT,ALT,FREEBSD,NETBSD,OPENBSD,OWL,SOLARIS,SUSE
bcrypt_y       $2y$      16       STRONG,ALT,OWL,SUSE
bcrypt_a       $2a$      16       STRONG,ALT,FREEBSD,NETBSD,OPENBSD,OWL,SOLARIS,SUSE
sha512crypt    $6$       15       STRONG,DEFAULT,GLIBC,FREEBSD,SOLARIS
```

https://github.com/besser82/libxcrypt/blob/v4.4.33/lib/hashes.conf#L41
