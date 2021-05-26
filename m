From: "alarixnia" <alarixnia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Wed, 26 May 2021 07:52:54 +0000
Message-ID: <124210.rc639485262@nixpkgs.nixlore.dev>
In-Reply-To: <124210.rc637642422@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev> <124210.rc637642422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#discussion_r639485262
X-GitHub-Login: alarixnia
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

We test all of these upstream because we have a "small" target that builds an extremely small bozohttpd for extremely low memory machines (think a couple of megabytes). The only one that affects anything other than which fragments of code are included is the "lua" and "ssl" options, which change dependencies. Since bozohttpd has to build entirely from the NetBSD base system, it is extremely unlikely that any new requirements would be added. I don't see how supporting them introduces any complexity.
