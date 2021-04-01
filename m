From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: 247.3 -> 247.6
Date: Thu, 01 Apr 2021 10:10:06 +0000
Message-ID: <118202.rc605537296@nixpkgs.nixlore.dev>
In-Reply-To: <118202.patch.1c3a4dbc0dd2@nixpkgs.nixlore.dev>
References: <118202@nixpkgs.nixlore.dev> <118202.patch.1c3a4dbc0dd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118202#discussion_r605537296
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch b/pkgs/os-specific/linux/systemd/0019-Revert-pkg-config-prefix-is-not-really-configurable-.patch
> @@ -1,4 +1,4 @@
> -From cd5b1075499b8498d9c700a317ad11a3199c447a Mon Sep 17 00:00:00 2001
> +From ba59e81758c3ae0382ee491181869ae4338a0f22 Mon Sep 17 00:00:00 2001
>  From: =?UTF-8?q?J=C3=B6rg=20Thalheim?= <joerg@thalheim.io>
>  Date: Sun, 6 Dec 2020 08:34:19 +0100
>  Subject: [PATCH 19/19] Revert "pkg-config: prefix is not really configurable,

This is not a revert of that commit anymore, the commit message doesn't apply anymore.
Upstream reverted most of the commit we initially reverted in this patch, except the
hardcoding of `prefix=/usr`.

We should change the commit message to something like

```
pkg-config: derive prefix from --prefix

Point prefix to the one configured, instead of `/usr` `systemd` has limited
support for making the pkgconfig prefix overridable, and interpolates those
values later down.

So we only need to patch this one value to get the correct paths.
See systemd/systemd@bc4e6e27922a2873985ab9367d79fb099f70b505 for details.
```
