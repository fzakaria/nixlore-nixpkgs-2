From: "tcbravo" <tcbravo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamehub: init at 0.16.0-1
Date: Thu, 04 Mar 2021 16:51:58 +0000
Message-ID: <99957.rc587640184@nixpkgs.nixlore.dev>
In-Reply-To: <99957.rc584362423@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev> <99957.rc584362423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957#discussion_r587640184
X-GitHub-Login: tcbravo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamehub/default.nix b/pkgs/games/gamehub/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "tkashkin";
> +    repo = pname;
> +    rev = "${version}-master";
> +    sha256 = "sha256-QcpqGydNkmAPrPxp/52+D6MS1I7k+CKHxr3/tpCukP8=";
> +  };
> +  nativeBuildInputs = [
> +    meson ninja vala pkg-config desktop-file-utils

Looks like it's looking for the wrong version of `glibc`. The version in the fork is [2.31](https://github.com/pasqui23/nixpkgs/blob/gamehub/pkgs/development/libraries/glibc/common.nix#L44), but unstable has been on [2.32](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/development/libraries/glibc/common.nix#L44) for a while, which would explain why it doesn't work (assuming you're on unstable, anyway). Could you try rebasing your branch on master?
