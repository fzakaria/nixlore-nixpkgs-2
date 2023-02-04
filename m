From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools.buildImage: Handle base images w/ duplicate rootfs diffs
Date: Sat, 04 Feb 2023 13:55:49 +0000
Message-ID: <214438.rc1096539967@nixpkgs.nixlore.dev>
In-Reply-To: <214438.patch.298c543e5528@nixpkgs.nixlore.dev>
References: <214438@nixpkgs.nixlore.dev> <214438.patch.298c543e5528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214438#discussion_r1096539967
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -1,6 +1,49 @@
>  # this test creates a simple GNU image with docker tools and sees if it executes
>  
> -import ./make-test-python.nix ({ pkgs, ... }: {
> +import ./make-test-python.nix ({ pkgs, ... }:
> +let
> +  # nixpkgs#214434: dockerTools.buildImage fails to unpack base images
> +  # containing duplicate rootfs diffs when those duplicate tarballs

```suggestion
  # containing duplicate layers when those duplicate tarballs
```

I guess layers are a bit like diffs, but not really, I think? Or does layer fail to convey something relevant?
