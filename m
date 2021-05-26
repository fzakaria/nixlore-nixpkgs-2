From: "liclac" <liclac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Wed, 26 May 2021 09:46:35 +0000
Message-ID: <124210.rc639569689@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642422@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r639569689
X-GitHub-Login: liclac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/bozohttpd/default.nix b/pkgs/servers/http/bozohttpd/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +, userSupport ? true
> +, cgiSupport ? true
> +, dirIndexSupport ? true
> +, dynamicContentSupport ? true
> +, sslSupport ? true
> +, luaSupport ? true
> +, lua
> +, htpasswdSupport ? true

Ensuring that packages do not bitrot when updated is firmly the maintainer's responsibility. If you're concerned for my workload, it's appreciated, but not necessary - I wouldn't have added these options if I wasn't confident that they would be maintainable. As nia says, they are unlikely to change.

But they could indeed use a CI pass, so I've added another `minimal` option and a `bozohttpd-minimal` top-level package, to roughly mirror the netbsd `small` target.
