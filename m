From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {pv,mosh}: fix on aarch64-darwin
Date: Wed, 22 Sep 2021 21:39:58 +0000
Message-ID: <137605.rc714330736@nixpkgs.nixlore.dev>
In-Reply-To: <137605.rc710483663@nixpkgs.nixlore.dev>
References: <137605@nixpkgs.nixlore.dev> <137605.rc710483663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137605#discussion_r714330736
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mosh/default.nix b/pkgs/tools/networking/mosh/default.nix
> @@ -31,6 +31,14 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
> +    # Fix build with Xcode 12.5 toolchain/case-insensitive filesystems
> +    # Backport of https://github.com/mobile-shell/mosh/commit/12199114fe4234f791ef4c306163901643b40538;
> +    # remove on next upstream release.
> +    patch -p0 < ${fetchpatch {
> +      url = "https://raw.githubusercontent.com/macports/macports-ports/70ca3f65e622c17582fd938602d800157ed951c3/net/mosh/files/patch-version-subdir.diff";
> +      sha256 = "1yyh6d07y9zbdx4fb0r56zkq9nd9knwzj22v4dfi55k4k42qxapd";
> +    }}

No, the best change would be to adopt this patch to cleanly apply without any extra flags or is this not possible at all?

Changing how patchFlags works is going to take multiple weeks to bubble down into master and needs to be done very carefully to not break half of the package.
