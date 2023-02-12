From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] stdenv: Nix-driven bootstrap of gcc
Date: Sun, 12 Feb 2023 16:31:41 +0000
Message-ID: <209870.rc1103832071@nixpkgs.nixlore.dev>
In-Reply-To: <209870.rc1093813097@nixpkgs.nixlore.dev>
References: <209870@nixpkgs.nixlore.dev> <209870.rc1093813097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209870#discussion_r1103832071
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibc/default.nix b/pkgs/development/libraries/glibc/default.nix
> @@ -4,6 +4,7 @@
>  , withGd ? false
>  , withLibcrypt? false
>  , buildPackages
> +, enableCopyLibGccHack ? !stdenv.enableGccExternalBootstrapForStdenv or false

> Making these things optional makes it very hard to reason about the system various configurations.

It's an artifact of my abandoned attempt to break this PR up into separate PRs that could pass CI independently in order to be reviewed.

I now acknowledge that it was a mistake to attempt that.

I've made this a local variable instead of a parameter.  It will be dropped as deadcode if/when we drop support for internal bootstrap.
