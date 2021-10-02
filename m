From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-enter: bind mount /etc/resolv.conf to chroot
Date: Sat, 02 Oct 2021 22:57:10 +0000
Message-ID: <137677.rc720739034@nixpkgs.nixlore.dev>
In-Reply-To: <137677.patch.9145f833cc40@nixpkgs.nixlore.dev>
References: <137677@nixpkgs.nixlore.dev> <137677.patch.9145f833cc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137677#discussion_r720739034
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -60,6 +60,34 @@ chmod 0755 "$mountPoint/dev" "$mountPoint/sys"
> [...]
> +    local chrootdir=$1 resolv_conf=$1/etc/resolv.conf
> +
> +    [[ -e /etc/resolv.conf ]] || return 0
> +
> +    # Handle resolv.conf as a symlink to somewhere else.
> +    if [[ -L $chrootdir/etc/resolv.conf ]]; then
> +      # readlink(1) should always give us *something* since we know at this point
> +      # it's a symlink. For simplicity, ignore the case of nested symlinks.

```suggestion
      # it's a symlink. For simplicity, ignore the case of nested symlinks.
      # We also ignore the possibility if `../`s escaping the root.
```
