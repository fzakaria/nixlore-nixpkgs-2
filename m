From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Sun, 10 Jan 2021 20:48:06 +0000
Message-ID: <108960.rc554620767@nixpkgs.nixlore.dev>
In-Reply-To: <108960.rc554618931@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.rc554618931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r554620767
X-GitHub-Login: mikroskeem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/default.nix b/pkgs/applications/virtualization/docker/default.nix
> @@ -64,16 +59,73 @@ rec {
> [...]
> +      nativeBuildInputs = [ pkgconfig go-md2man go libtool installShellFiles ];
> +      buildInputs = [
> +        makeWrapper sqlite lvm2 btrfs-progs systemd libseccomp
> +      ];
> +
> +      extraPath = optionals (stdenv.isLinux) (makeBinPath [ iproute iptables e2fsprogs xz xfsprogs procps util-linux git ]);
> +
> +      dontStrip = true;

Probably unnecessary now - looking at [other Linux distribution packaging script](https://github.com/archlinux/svntogit-community/commit/ff77881c461d895472a91f4f04da43b878bf58e5#diff-37538beb61ff63edebbf735dfcf39e5d732f49183d6beb097169d971875ca422L17), then they dropped it as well :thinking:

`# don't strip binaries! A sha1 is used to check binary consistency.` - I wonder what this really means.
