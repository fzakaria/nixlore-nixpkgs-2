From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.8.4 -> 1.8.9
Date: Sun, 22 Jan 2023 10:46:55 +0000
Message-ID: <212032.rc1083429607@nixpkgs.nixlore.dev>
In-Reply-To: <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
References: <212032@nixpkgs.nixlore.dev> <212032.patch.815282d1c030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212032#discussion_r1083429607
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch b/pkgs/os-specific/linux/firmware/fwupd/install-fwupdplugin-to-out.patch
> @@ -1,37 +1,104 @@
> [...]
> +@@ -240,7 +240,7 @@ fwupdtool = executable(
> +     plugin_libs,
> +   ],
> +   install: true,
> +-  install_rpath: libdir_pkg,
> ++  install_rpath: daemonlibdir,
> +   install_dir: bindir
> + )

Looks like something ate a line of the patch, leading to 

```
error: corrupt patch at line 105
```

when using `git apply`:

```suggestion
 )
 
```
