From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] systemd: switch to unified cgroup hierarchy by default
Date: Tue, 17 Nov 2020 21:20:44 +0000
Message-ID: <104094.rc525531917@nixpkgs.nixlore.dev>
In-Reply-To: <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
References: <104094@nixpkgs.nixlore.dev> <104094.patch.d22b3ed4bcd2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104094#discussion_r525531917
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
> @@ -281,9 +281,6 @@ stdenv.mkDerivation {
>      "-Dmount-path=${utillinux}/bin/mount"
>      "-Dumount-path=${utillinux}/bin/umount"
>      "-Dcreate-log-dirs=false"
> -    # Upstream uses cgroupsv2 by default. To support docker and other
> -    # container managers we still need v1.
> -    "-Ddefault-hierarchy=hybrid"

Ugh, why not be explicit? Both here and via the module system. If we have this in the module system we can throw proper warnings/errors when docker is enabled.
