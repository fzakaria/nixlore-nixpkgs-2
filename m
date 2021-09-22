From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {pv,mosh}: fix on aarch64-darwin
Date: Wed, 22 Sep 2021 15:11:39 +0000
Message-ID: <137605.rc714046209@nixpkgs.nixlore.dev>
In-Reply-To: <137605.rc710483663@nixpkgs.nixlore.dev>
References: <137605@nixpkgs.nixlore.dev> <137605.rc710483663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137605#discussion_r714046209
X-GitHub-Login: emilazy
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

Sure, you can do whatever you want. I think the best change would be to allow for per-patch `patchFlags`; there's a lot of other packages using this pattern if you grep, so the inability to override flags per-patch is a persistent problem.
