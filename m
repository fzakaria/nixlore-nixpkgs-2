From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgsMusl.networkmanager: fix build
Date: Sun, 19 Feb 2023 10:54:02 +0000
Message-ID: <217023.c1435955340@nixpkgs.nixlore.dev>
In-Reply-To: <217023@nixpkgs.nixlore.dev>
References: <217023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217023#issuecomment-1435955340
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reminding me to look at upstream!

It is actually ppp's development headers that try to use `net/ppp_defs.h`, which is provided by glibc but not all libcs.
There has indeed been some activity on an alternative fix on this.

While previously the most common fix in distros ([Gentoo](https://packages.gentoo.org/packages/net-libs/ppp-defs), [Void](https://github.com/void-linux/void-packages/blob/master/srcpkgs/ppp/template#L41), [Alpine](https://git.alpinelinux.org/aports/tree/main/ppp/APKBUILD#n73)) was to provide a `net/ppp_defs.h` header file ourselves, now the ppp upstream has started including `linux/ppp_defs.h` directly, so the shim is no longer needed.
[The use of <net/ppp_defs.h> isn't guranteed to exist on Linux (e.g. uclibc, buildroot, others)](https://github.com/ppp-project/ppp/commit/509f04959ad891d7f981f035ed461d51bd1f74b0#diff-fce74493c85fc351cb2f244e8d334a3f3a36e57e7f9526e9d40c862012bbc96f).

I will cherry-pick the upstream fix on ppp instead, and it can be removed in ppp 2.5.0 (future release).
