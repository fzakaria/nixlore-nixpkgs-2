From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] docker: 20.10.7 -> 20.10.8
Date: Wed, 11 Aug 2021 10:53:30 +0000
Message-ID: <132717.rc686718909@nixpkgs.nixlore.dev>
In-Reply-To: <132717.rc686007836@nixpkgs.nixlore.dev>
References: <132717@nixpkgs.nixlore.dev> <132717.rc686007836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132717#discussion_r686718909
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/containerd/1.4.nix b/pkgs/applications/virtualization/containerd/1.4.nix
> @@ -0,0 +1,56 @@
> [...]
> +  nativeBuildInputs = [ go-md2man installShellFiles util-linux ];
> +
> +  buildInputs = [ btrfs-progs ];
> +
> +  buildFlags = [ "VERSION=v${version}" "REVISION=${src.rev}" ];
> +
> +  BUILDTAGS = [ ]
> +    ++ lib.optional (btrfs-progs == null) "no_btrfs";

Dropped the conditional.
