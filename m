From: "medusalix" <medusalix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xow: 0.4 -> 0.5
Date: Wed, 01 Jul 2020 09:53:18 +0000
Message-ID: <91403.rc448251294@nixpkgs.nixlore.dev>
In-Reply-To: <91403.rc445249867@nixpkgs.nixlore.dev>
References: <91403@nixpkgs.nixlore.dev> <91403.rc445249867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91403#discussion_r448251294
X-GitHub-Login: medusalix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/drivers/xow/default.nix b/pkgs/misc/drivers/xow/default.nix
> @@ -20,7 +25,14 @@ stdenv.mkDerivation rec {
>      "MODPDIR=${placeholder ''out''}/lib/modprobe.d"
>      "SYSDDIR=${placeholder ''out''}/lib/systemd/system"

```make
PREFIX := /usr/local
LIBEXECDIR := $(PREFIX)/libexec
LIBDIR := $(PREFIX)/lib
UDEVDIR := $(LIBDIR)/udev/rules.d
MODLDIR := $(LIBDIR)/modules-load.d
MODPDIR := $(LIBDIR)/modprobe.d
SYSDDIR := $(LIBDIR)/systemd/system
```

@jtojnar This is what I've come up with regarding my last comment. I don't want to make changes to the installation directory a third time, so I need your full approval before I commit this.
