From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Do not merge] autoconfCache: new hook
Date: Wed, 11 May 2022 14:28:28 +0000
Message-ID: <172395.rc870377232@nixpkgs.nixlore.dev>
In-Reply-To: <172395@nixpkgs.nixlore.dev>
References: <172395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172395#discussion_r870377232
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/autoconf-cache/src/setup-hook.in b/pkgs/build-support/autoconf-cache/src/setup-hook.in
> @@ -0,0 +1,7 @@
> +autoconfCacheFiles+=(@out@/share/autoconf-cache/config.cache)
> +preConfigureHooks+=(_autoconfCache)
> +
> +_autoconfCache() {
> +	cat ${autoconfCacheFiles[@]} > /tmp/config.cache

I think we want to use an env and ``mktemp -d``.
