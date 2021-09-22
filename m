From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {pv,mosh}: fix on aarch64-darwin
Date: Wed, 22 Sep 2021 14:32:10 +0000
Message-ID: <137605.rc714006145@nixpkgs.nixlore.dev>
In-Reply-To: <137605.rc710483663@nixpkgs.nixlore.dev>
References: <137605@nixpkgs.nixlore.dev> <137605.rc710483663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137605#discussion_r714006145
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

Can we edit the patch instead to fit into patches? I am overwriting src and patches for mosh and this breaks my other patches and causes merge conflicts. Also I don't think we should do such hackery.
