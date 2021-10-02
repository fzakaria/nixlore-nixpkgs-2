From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixos-enter: bind mount /etc/resolv.conf to chroot
Date: Sat, 02 Oct 2021 22:59:44 +0000
Message-ID: <137677.rc720739244@nixpkgs.nixlore.dev>
In-Reply-To: <137677.patch.9145f833cc40@nixpkgs.nixlore.dev>
References: <137677@nixpkgs.nixlore.dev> <137677.patch.9145f833cc40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137677#discussion_r720739244
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-enter.sh b/nixos/modules/installer/tools/nixos-enter.sh
> @@ -60,6 +60,34 @@ chmod 0755 "$mountPoint/dev" "$mountPoint/sys"
> [...]
> +    if [[ ! -f $resolv_conf ]]; then
> +      install -Dm644 /dev/null "$resolv_conf" || return 1
> +    fi
> +
> +    mount --bind /etc/resolv.conf "$resolv_conf"
> +}
> +
> +chroot_add_resolv_conf "$mountPoint" || print "ERROR: failed to setup resolv.conf"

```suggestion
chroot_add_resolv_conf "$mountPoint" || print "ERROR: failed to set up resolv.conf"
```

noun: setup
verb: set up
