From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fixes, buildflags -> ldflags/tags
Date: Sun, 22 Aug 2021 19:54:50 +0000
Message-ID: <135220.rc693548855@nixpkgs.nixlore.dev>
In-Reply-To: <135220.patch.d7137876e679@nixpkgs.nixlore.dev>
References: <135220@nixpkgs.nixlore.dev> <135220.patch.d7137876e679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135220#discussion_r693548855
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/default.nix b/pkgs/applications/virtualization/containerd/default.nix
> @@ -27,14 +27,12 @@ buildGoModule rec {
> [...]
>  
> -  buildFlags = [ "VERSION=v${version}" "REVISION=${src.rev}" ];
> -
>    BUILDTAGS = lib.optionals (btrfs-progs == null) [ "no_btrfs" ];
>  
>    buildPhase = ''
>      runHook preBuild
>      patchShebangs .

This should be more precise.
