From: "Philipp-M" <Philipp-M@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix zfs legacy mount
Date: Sun, 31 Jan 2021 11:45:16 +0000
Message-ID: <111375.rc567413488@nixpkgs.nixlore.dev>
In-Reply-To: <111375.rc567356213@nixpkgs.nixlore.dev>
References: <111375@nixpkgs.nixlore.dev> <111375.rc567356213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111375#discussion_r567413488
X-GitHub-Login: Philipp-M
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -21,6 +21,13 @@ let
>    buildKernel = any (n: n == configFile) [ "kernel" "all" ];
>    buildUser = any (n: n == configFile) [ "user" "all" ];
>  
> +  # remove this patch at the next ZFS release

Hmm the next version? I'm not sure is there a release schedule plan? The patch/commit is already in upstream, so I guess the next minor/patch release like 2.0.2? I could write something like `... next ZFS release (> 2.0.1)`
