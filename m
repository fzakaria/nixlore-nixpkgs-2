From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: use libgcc from pkgsHostHost
Date: Sun, 22 Oct 2023 10:08:47 +0000
Message-ID: <259964.rc1367875983@nixpkgs.nixlore.dev>
In-Reply-To: <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
References: <259964@nixpkgs.nixlore.dev> <259964.patch.be6561ee4b60@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259964#discussion_r1367875983
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -91,8 +92,8 @@ in
>      #
>      makeFlags =
>        (previousAttrs.makeFlags or [])
> -      ++ lib.optionals (libgcc != null) [
> -        "user-defined-trusted-dirs=${libgcc}/lib"
> +      ++ lib.optionals (libgccHostHost != null) [
> +        "user-defined-trusted-dirs=${libgccHostHost}/lib"
>        ];

```suggestion
      ++ lib.optionals (libgcc != null) [
        "user-defined-trusted-dirs=${libgcc}/lib"
      ];
```
