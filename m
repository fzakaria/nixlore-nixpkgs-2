From: "rrbutani" <rrbutani@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_latest: move to aliases.nix
Date: Thu, 04 May 2023 17:17:41 +0000
Message-ID: <229852.rc1185296737@nixpkgs.nixlore.dev>
In-Reply-To: <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
References: <229852@nixpkgs.nixlore.dev> <229852.patch.9a7f2b9d3c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229852#discussion_r1185296737
X-GitHub-Login: rrbutani
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -15589,7 +15587,7 @@ with pkgs;
>        else if platform.isAndroid then 12
>        else if platform.isLinux then 11
>        else if platform.isWasm then 12
> -      else latest_version;
> +      else 14;

This seems like (imo) the one place where picking the latest version might actually be what we want? (assuming that newest LLVM is our best bet at providing support for other/untested platforms)

On the other hand there probably aren't many users relying on this fallback anyways (even if we forget to bump this it's probably okay) and I'd rather see us gain the ability to [specify the LLVM version as part of the system config](https://github.com/NixOS/nixpkgs/commit/52f870793098fae92a701d44eff77b423ca080cc) anyways. So I think this is fine.
