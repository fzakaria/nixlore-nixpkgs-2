From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] systemd: don't taint on unmerged /usr
Date: Tue, 04 Oct 2022 09:48:42 +0000
Message-ID: <194331.rc986662911@nixpkgs.nixlore.dev>
In-Reply-To: <194331.patch.5a8e48c968c8@nixpkgs.nixlore.dev>
References: <194331@nixpkgs.nixlore.dev> <194331.patch.5a8e48c968c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194331#discussion_r986662911
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/0018-core-don-t-taint-on-unmerged-usr.patch b/pkgs/os-specific/linux/systemd/0018-core-don-t-taint-on-unmerged-usr.patch
> @@ -0,0 +1,30 @@
> [...]
> +From: oxalica <oxalicc@pm.me>
> +Date: Tue, 4 Oct 2022 09:18:07 +0800
> +Subject: [PATCH] core: don't taint on unmerged /usr
> +
> +NixOS has very different approach towards /bin and /sbin - they don't really exist (except for /bin/sh and /usr/bin/env, because these are used heavily in shebangs around the world).
> +The concept of merged or unmerged usr doesn't really apply here at all, it's neither of the two.
> +Users don't execute things from /bin or /sbin, there's nothing else in there.
> +In all cases, systemd doesn't look things up from /usr/bin or /bin, so showing the taint isn't really helpful.

Can you reflow that patch to a less large line width?
