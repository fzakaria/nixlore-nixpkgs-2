From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doc/stdenv/meta.chapter.md: document meta.badPlatforms
Date: Thu, 13 Apr 2023 22:18:28 +0000
Message-ID: <225276.rc1166081046@nixpkgs.nixlore.dev>
In-Reply-To: <225276.patch.2b6de0562a44@nixpkgs.nixlore.dev>
References: <225276@nixpkgs.nixlore.dev> <225276.patch.2b6de0562a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225276#discussion_r1166081046
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -86,6 +86,17 @@ meta.platforms = lib.platforms.linux;
> [...]
> +### `badPlatforms` {#var-meta-badPlatforms}
> +
> +The list of Nix platform types on which the package is known not to be buildable.  Hydra will never create prebuilt binaries for these platform types, even if they are in `meta.platforms`.  In general it is preferable to set `meta.platforms = lib.platforms.all` and then exclude any platforms on which the package is known not to build.  For example, a package which requires dynamic linking and cannot be linked statically could use this:
> +
> +```nix
> +meta.platforms = lib.platforms.all;
> +meta.badPlatforms = [ lib.systems.inspect.patterns.isStatic ];
> +```

Ideally we'd have a complete example that we could refer to. We have to expect readers to drop into any piece of documentation with barely any contextual knowledge of Nix or Nixpkgs idioms or inner workings. While this snippet is enough if you know that it would apply in a `mkDerivation` call, it gets really confusing if you don't. Maybe in the example introduction we can refer and link to a full example, outlining how this snippet would fit in and which effect it would have.
