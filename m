From: "mikroskeem" <mikroskeem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker: 19.03.4 -> 20.10.2
Date: Wed, 13 Jan 2021 06:46:58 +0000
Message-ID: <108960.rc556295434@nixpkgs.nixlore.dev>
In-Reply-To: <108960.rc554618931@nixpkgs.nixlore.dev>
References: <108960@nixpkgs.nixlore.dev> <108960.rc554618931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108960#discussion_r556295434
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

It's already removed - see latest changes. I just left conversation in unresolved state.

EDIT: well turns out I didn't, remembered wrong - but now it's gone.
