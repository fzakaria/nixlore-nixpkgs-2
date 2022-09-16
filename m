From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] allow fetchpatch everywhere, without restrictions
Date: Fri, 16 Sep 2022 09:11:42 +0000
Message-ID: <188587.rc972814714@nixpkgs.nixlore.dev>
In-Reply-To: <188587.patch.5af5661a3a99@nixpkgs.nixlore.dev>
References: <188587@nixpkgs.nixlore.dev> <188587.patch.5af5661a3a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188587#discussion_r972814714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/binutils/default.nix b/pkgs/development/tools/misc/binutils/default.nix
> @@ -68,11 +69,26 @@ stdenv.mkDerivation {
> [...]
> -    ./0001-Revert-libtool.m4-fix-nm-BSD-flag-detection.patch
> +
> +    # If the following patch is ever dropped, please ensure that at
> +    # least one other patch in binutils uses `fetchpatch`, and move
> +    # this comment to that patch.  Having a `fetchpatch` in binutils
> +    # serves as a regression test to ensure that there are no
> +    # dependency cycles preventing it from being used in even the
> +    # earliest stages of stdenv bootstrapping.

```suggestion
    # earliest stages of stdenv bootstrapping.
    #./0001-Revert-libtool.m4-fix-nm-BSD-flag-detection.patch
```
