From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: unlock for 5.15
Date: Thu, 11 Nov 2021 12:20:01 +0000
Message-ID: <145458.rc747453094@nixpkgs.nixlore.dev>
In-Reply-To: <145458.rc747267836@nixpkgs.nixlore.dev>
References: <145458@nixpkgs.nixlore.dev> <145458.rc747267836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145458#discussion_r747453094
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zfs/default.nix b/pkgs/os-specific/linux/zfs/default.nix
> @@ -226,17 +226,17 @@ in {
> [...]
>      # this package should point to a version / git revision compatible with the latest kernel release
>      # IMPORTANT: Always use a tagged release candidate or commits from the
>      # zfs-<version>-staging branch, because this is tested by the OpenZFS
>      # maintainers.
> -    version = "2.1.1";
> -    # rev = "0000000000000000000000000000000000000000";
> +    version = "2021-11-04";
> +    rev = "4b87c1981d47655fd2eec2fb95179818240c4945";

Hm, the `META` file still only states 5.14 (https://github.com/openzfs/zfs/blob/zfs-2.1.1/META#L9). Instead of “unlocking” it for everyone and potentially corrupting everyone's filesystem, could you use `allowBroken = true;`?
