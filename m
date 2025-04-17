From: "shelvacu" <shelvacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Thu, 17 Apr 2025 09:06:54 +0000
Message-ID: <94937.rc2048552381@nixpkgs.nixlore.dev>
In-Reply-To: <94937.patch.260335ada9bf@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev> <94937.patch.260335ada9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#discussion_r2048552381
X-GitHub-Login: shelvacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/fix_path_attribute_in_getconf.patch b/pkgs/development/libraries/glibc/fix_path_attribute_in_getconf.patch
> @@ -3,4 +3,4 @@ diff -ubr glibc-2.17-orig/sysdeps/unix/confstr.h glibc-2.17/sysdeps/unix/confstr
>  +++ glibc-2.17/sysdeps/unix/confstr.h	2013-06-03 22:04:39.469376740 +0200
>  @@ -1 +1 @@
>  -#define	CS_PATH	"/bin:/usr/bin"
> -+#define	CS_PATH	"/run/current-system/sw/bin:/bin:/usr/bin"
> ++#define	CS_PATH	"/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin"

```suggestion
+#define	CS_PATH	"/run/current-system/sw/bin:/nix/var/nix/profiles/default/bin:/usr/bin:/bin"
```

Per the other comments, we want to keep `/bin` and `/usr/bin` so that binaries work on linux systems other than NixOS. They do no harm while running on NixOS
