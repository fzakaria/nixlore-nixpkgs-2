From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgsMusl.polkit: fix build
Date: Sat, 13 Aug 2022 15:40:47 +0000
Message-ID: <186446.rc945161361@nixpkgs.nixlore.dev>
In-Reply-To: <186446.patch.7bce365d8af2@nixpkgs.nixlore.dev>
References: <186446@nixpkgs.nixlore.dev> <186446.patch.7bce365d8af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186446#discussion_r945161361
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/polkit/default.nix b/pkgs/development/libraries/polkit/default.nix
> @@ -56,15 +56,14 @@ stdenv.mkDerivation rec {
> [...]
>      # Upstream MR: https://gitlab.freedesktop.org/polkit/polkit/merge_requests/10
> -    # We use the version of the patch that Alpine uses successfully.
> +    # NOTE: Remove after the next release
>      (fetchpatch {
> -      name = "make-innetgr-optional.patch";
> -      url = "https://git.alpinelinux.org/aports/plain/community/polkit/make-innetgr-optional.patch?id=424ecbb6e9e3a215c978b58c05e5c112d88dddfc";
> -      sha256 = "0iyiksqk29sizwaa4623bv683px1fny67639qpb1him89hza00wy";
> +      url = "https://gitlab.freedesktop.org/polkit/polkit/-/commit/b57deee8178190a7ecc75290fa13cf7daabc2c66.patch";

Please restore the patch name, it's very useful.
