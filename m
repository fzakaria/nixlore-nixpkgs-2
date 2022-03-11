From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ruby: specify RUBY_REVISION
Date: Fri, 11 Mar 2022 08:34:32 +0000
Message-ID: <161801.rc824493645@nixpkgs.nixlore.dev>
In-Reply-To: <161801@nixpkgs.nixlore.dev>
References: <161801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161801#discussion_r824493645
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/ruby/patchsets.nix b/pkgs/development/interpreters/ruby/patchsets.nix
> @@ -1,15 +1,21 @@
> [...]
> +  "3.0.3" =
> +    [ ./skip-installing-bundled-gems-2.7.patch ]
> +    ++ ops useRailsExpress [
> +      "${patchSet}/patches/ruby/3.0/head/railsexpress/01-improve-gc-stats.patch"
> +      "${patchSet}/patches/ruby/3.0/head/railsexpress/02-malloc-trim.patch"
> +    ];
> +  "3.1.0" =
> +    [ ./skip-installing-bundled-gems-3.1.patch ]

Shouldn't we ship those bundled gems? I mean, we generally should provide an experience as closer as upstream wants, unless we have a better justification.

But maybe this discussion should be made in another issue/PR. I am fine in keeping this here for now.
