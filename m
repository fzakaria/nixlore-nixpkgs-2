From: "TethysSvensson" <TethysSvensson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] busybox: Add a default udhcpc dispatcher script
Date: Tue, 28 Jul 2020 21:22:23 +0000
Message-ID: <92581.rc461887483@nixpkgs.nixlore.dev>
In-Reply-To: <92581.rc461882190@nixpkgs.nixlore.dev>
References: <92581@nixpkgs.nixlore.dev> <92581.rc461882190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92581#discussion_r461887483
X-GitHub-Login: TethysSvensson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/busybox/default.script b/pkgs/os-specific/linux/busybox/default.script
> @@ -0,0 +1,66 @@
> +#!@bash@/bin/sh

It came from debian. For instance http://deb.debian.org/debian/pool/main/b/busybox/busybox_1.30.1-4.debian.tar.xz

The only changes I've made from upstream is that I have replaced all references to `some-tool` with `@some-pkgs@/bin/some-tool` and I have removed a few places that depended on `/sbin/resolvconf`.

I can rewrite this to use the upstream `default.script` instead.

I am unsure what to do about the `/sbin/resolvconf` part. It obviously will not work on NixOS, however I am not really sure if the typical user of this binary will care about that anyways?
