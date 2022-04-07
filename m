From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lxd: Add VMs support
Date: Thu, 07 Apr 2022 11:05:38 +0000
Message-ID: <166858.rc845005373@nixpkgs.nixlore.dev>
In-Reply-To: <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
References: <166858@nixpkgs.nixlore.dev> <166858.patch.29e435f09885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166858#discussion_r845005373
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/lxd/default.nix b/pkgs/tools/admin/lxd/default.nix
> @@ -1,64 +1,70 @@
> [...]
> -    # test binaries, code generation
> -    rm $out/bin/{deps,macaroon-identity,generate}
> +  binPath = lib.makeBinPath (
> +    [ iptables ]
> +    ++ [ acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu attr ]
> +    ++ lib.optionals useQemu [ qemu-utils qemu_kvm lxdAgent ]
> +    ++ [ apparmor_parser ]
> +    ++ [ "$out" ]

```suggestion
    [ apparmor_parser iptables acl rsync gnutar xz btrfs-progs gzip dnsmasq squashfsTools iproute2 bash criu attr ]
    ++ lib.optionals useQemu [ qemu-utils qemu_kvm lxdAgent ]
    ++ [ "$out" ]
```
