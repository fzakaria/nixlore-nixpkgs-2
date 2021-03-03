From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gamehub: init at 0.16.0-1
Date: Wed, 03 Mar 2021 23:11:00 +0000
Message-ID: <99957.rc586861185@nixpkgs.nixlore.dev>
In-Reply-To: <99957.rc584362423@nixpkgs.nixlore.dev>
References: <99957@nixpkgs.nixlore.dev> <99957.rc584362423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99957#discussion_r586861185
X-GitHub-Login: pasqui23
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

With `wrapGAppsHook` added to nativeBuildInputs I get the following error on run:
```
~/.nix-profile/bin/gamehub: /nix/store/9df65igwjmf2wbw0gbrrgair6piqjgmi-glibc-2.31/lib/libc.so.6: version `GLIBC_2.32' not found (required by /nix/store/fdbsckqrhfmwy73mck958pcw5z51wa3b-systemd-247.2/lib/libsystemd.so.0)
```
