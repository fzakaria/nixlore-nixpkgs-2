From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] containerd: 1.5.1 -> 1.5.2, use buildGoModule
Date: Sat, 22 May 2021 14:04:20 +0000
Message-ID: <123741.rc637407953@nixpkgs.nixlore.dev>
In-Reply-To: <123741.patch.5c12a3b15e08@nixpkgs.nixlore.dev>
References: <123741@nixpkgs.nixlore.dev> <123741.patch.5c12a3b15e08@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123741#discussion_r637407953
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/docker/containerd.nix b/pkgs/applications/virtualization/docker/containerd.nix
> @@ -0,0 +1,57 @@
> [...]
> +  nativeBuildInputs = [ go-md2man installShellFiles util-linux ];
> +
> +  buildInputs = [ btrfs-progs ];
> +
> +  buildFlags = [ "VERSION=v${version}" "REVISION=${src.rev}" ];
> +
> +  BUILDTAGS = [ ]
> +    ++ lib.optional (btrfs-progs == null) "no_btrfs";

```suggestion
  BUILDTAGS = lib.optional (btrfs-progs == null) "no_btrfs";
```
