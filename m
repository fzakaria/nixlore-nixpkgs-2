From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/qemu-vm: fix running VM with `QEMU_NET_OPTS`
Date: Wed, 06 Oct 2021 15:01:45 +0000
Message-ID: <140753.rc723371000@nixpkgs.nixlore.dev>
In-Reply-To: <140753.patch.f700a92d5c2b@nixpkgs.nixlore.dev>
References: <140753@nixpkgs.nixlore.dev> <140753.patch.f700a92d5c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140753#discussion_r723371000
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -769,18 +769,19 @@ in
> [...]
>            ({ proto, from, host, guest }:
>              if from == "host"
>                then "hostfwd=${proto}:${host.address}:${toString host.port}-" +
>                     "${guest.address}:${toString guest.port},"
>                else "'guestfwd=${proto}:${guest.address}:${toString guest.port}-" +
>                     "cmd:${pkgs.netcat}/bin/nc ${host.address} ${toString host.port}',"
>            );
> +        forwardingOptions = "${optionalString (forwardingOptions' != "") ","}${forwardingOptions'}";

You can do `cfg.forwardPorts != []` to avoid defining `forwardingOptions'`.
