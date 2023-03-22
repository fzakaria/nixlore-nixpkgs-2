From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/flatpak: fix launching flatpaks with `DBusActivatable=true`
Date: Wed, 22 Mar 2023 20:21:12 +0000
Message-ID: <222569.rc1145367542@nixpkgs.nixlore.dev>
In-Reply-To: <222569.patch.d2b0a30657c2@nixpkgs.nixlore.dev>
References: <222569@nixpkgs.nixlore.dev> <222569.patch.d2b0a30657c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222569#discussion_r1145367542
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch b/pkgs/os-specific/linux/systemd/0015-path-util.h-add-placeholder-for-DEFAULT_PATH_NORMAL.patch
> @@ -19,8 +19,8 @@ index 22d3632e6e..1e8bbb242b 100644
>   
>  -#define DEFAULT_PATH_NORMAL PATH_SBIN_BIN("/usr/local/") ":" PATH_SBIN_BIN("/usr/")
>  -#define DEFAULT_PATH_NORMAL_NULSTR PATH_SBIN_BIN_NULSTR("/usr/local/") PATH_SBIN_BIN_NULSTR("/usr/")
> -+#define DEFAULT_PATH_NORMAL "@defaultPathNormal@"
> -+#define DEFAULT_PATH_NORMAL_NULSTR "@defaultPathNormal@\0"
> ++#define DEFAULT_PATH_NORMAL "@defaultPathNormal@" ":" PATH_SBIN_BIN("/run/current-system/sw/")

This is a world rebuild, and quite a drastical change from how we treat this currently.

This will essentially mean systemd units can now contain relative paths, which may (or may not) refer to something ambiently installed to the NixOS system. I'm not a fan of that.

I still don't understand why this is necessary in first place. Who is creating these unit files with `flatpak` in `ExecStart=`. Is there a way we can just patch in an absolute path there?
