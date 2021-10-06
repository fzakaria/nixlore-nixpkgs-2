From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: fix running VM with `QEMU_NET_OPTS`
Date: Wed, 06 Oct 2021 21:11:55 +0000
Message-ID: <140753.rc723679366@nixpkgs.nixlore.dev>
In-Reply-To: <140753.patch.f700a92d5c2b@nixpkgs.nixlore.dev>
References: <140753@nixpkgs.nixlore.dev> <140753.patch.f700a92d5c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140753#discussion_r723679366
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -780,7 +780,7 @@ in
>        in
>        [
>          "-net nic,netdev=user.0,model=virtio"
> -        "-netdev user,id=user.0,${forwardingOptions}\${QEMU_NET_OPTS:+,$QEMU_NET_OPTS}"
> +        "-netdev user,id=user.0,${forwardingOptions}$QEMU_NET_OPTS"

```suggestion
        "-netdev user,id=user.0,${forwardingOptions}\"$QEMU_NET_OPTS\""
```
I forgot to quote, sorry.
