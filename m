From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] treewide: fixes, buildflags -> ldflags/tags
Date: Sun, 22 Aug 2021 20:21:04 +0000
Message-ID: <135220.rc693552059@nixpkgs.nixlore.dev>
In-Reply-To: <135220.rc693548855@nixpkgs.nixlore.dev>
References: <135220@nixpkgs.nixlore.dev> <135220.rc693548855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135220#discussion_r693552059
X-GitHub-Login: zowoq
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

Feel free to submit a PR fixing this in both of the `containerd` derivations.
