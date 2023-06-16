From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: fix evaluation and build on aarch64 systems
Date: Fri, 16 Jun 2023 07:47:10 +0000
Message-ID: <237873.rc1231908036@nixpkgs.nixlore.dev>
In-Reply-To: <237873.rc1231898436@nixpkgs.nixlore.dev>
References: <237873@nixpkgs.nixlore.dev> <237873.rc1231898436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237873#discussion_r1231908036
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/unstable.nix b/pkgs/os-specific/linux/zfs/unstable.nix
> @@ -13,19 +14,22 @@ callPackage ./generic.nix args {
> [...]
> 
>    # this package should point to a version / git revision compatible with the latest kernel release
>    # IMPORTANT: Always use a tagged release candidate or commits from the
>    # zfs-<version>-staging branch, because this is tested by the OpenZFS
>    # maintainers.
> -  version = "2.1.12-staging-2023-04-18";
> -  rev = "e25f9131d679692704c11dc0c1df6d4585b70c35";
> +  version = "2.1.12";

(usually, staging heads contains also performance/feature fixes, etc. But I agree that we want to focus on kernel updates)
