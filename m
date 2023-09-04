From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] anbox: unbreak
Date: Mon, 04 Sep 2023 07:13:17 +0000
Message-ID: <253146.rc1314524278@nixpkgs.nixlore.dev>
In-Reply-To: <253146.rc1314329888@nixpkgs.nixlore.dev>
References: <253146@nixpkgs.nixlore.dev> <253146.rc1314329888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253146#discussion_r1314524278
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/anbox/default.nix b/pkgs/os-specific/linux/anbox/default.nix
> @@ -118,8 +112,30 @@ stdenv.mkDerivation rec {
> [...]
> +  patches = [
> +    # Fixes compatibility with lxc 4
> +    (fetchpatch {
> +      url = "https://git.alpinelinux.org/aports/plain/community/anbox/lxc4.patch?id=64243590a16aee8d4e72061886fc1b15256492c3";
> +      sha256 = "1da5xyzyjza1g2q9nbxb4p3njj2sf3q71vkpvmmdphia5qnb0gk5";
> +    })
> +    # Wait 10× more time when starting
> +    # Not *strictly* needed, but helps a lot on slower hardware

I think the purpose of this patcheset is to get anbox to a more usable state. I wouldn't spend more energy on doing proper things as upstream is dead.
