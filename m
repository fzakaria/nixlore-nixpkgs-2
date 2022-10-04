From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Introduce mkBinaryCache function
Date: Tue, 04 Oct 2022 11:19:34 +0000
Message-ID: <194345.rc986741470@nixpkgs.nixlore.dev>
In-Reply-To: <194345.r1129729099@nixpkgs.nixlore.dev>
References: <194345@nixpkgs.nixlore.dev> <194345.r1129729099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194345#discussion_r986741470
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/binary-cache.nix b/pkgs/build-support/binary-cache.nix
> @@ -0,0 +1,77 @@
> [...]
> +{ name ? "binary-cache"
> +, rootPaths
> +}:
> +
> +stdenv.mkDerivation {
> +  inherit name;
> +
> +  __structuredAttrs = true;

Was `__structuredAttrs` ever stabilized?  I can't find it in the manual and it only seems to be used in two places in nixpkgs, both of which are `build-support` ~~routines that aren't used by anything else (i.e. they are unreachable).~~ Edit, nevermind, `closure-info` is used elsewhere.

There are a couple of other comments elsewhere in nixpkgs about `__structuredAttrs` not being available.
