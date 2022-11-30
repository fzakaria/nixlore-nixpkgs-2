From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/doc/rl-2211: cleanup
Date: Wed, 30 Nov 2022 00:59:31 +0000
Message-ID: <203391.rc1035428957@nixpkgs.nixlore.dev>
In-Reply-To: <203391.rc1033549603@nixpkgs.nixlore.dev>
References: <203391@nixpkgs.nixlore.dev> <203391.rc1033549603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203391#discussion_r1035428957
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2211.section.md b/nixos/doc/manual/release-notes/rl-2211.section.md
> @@ -1,14 +1,55 @@
> [...]
> +- Perl has been updated to 5.36, and its core module `HTTP::Tiny` was patched to verify SSL/TLS certificates by default.
> +
> +- `emacs` enables native compilation which means:
> +  - Emacs packages from Nixpkgs, builtin or not, will do native compilation ahead of time so you can enjoy the benefit of native compilation without compiling them on you machine;
> +  - Emacs packages from somewhere else, e.g. `package-install`, will do asynchronously deferred native compilation. If you do not want this, maybe to avoid CPU consumption for compilation, you can use `(setq native-comp-deferred-compilation nil)` to disable it while still enjoy the benefit of native compilation for packages from Nixpkgs.
> +
> +- `nixos-generate-config` now generates configurations that can be built in pure
> +  mode. This is achieved by setting the new `nixpkgs.hostPlatform` option.

Do we have any documentation for this that isn't some GitHub issue, though? Don't think the flakes manual has anything on it...
