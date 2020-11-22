From: "rissson" <rissson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/unbound: add settings option, deprecate extraConfig
Date: Sun, 22 Nov 2020 21:33:26 +0000
Message-ID: <89572.rc528407848@nixpkgs.nixlore.dev>
In-Reply-To: <89572.rc528356008@nixpkgs.nixlore.dev>
References: <89572@nixpkgs.nixlore.dev> <89572.rc528356008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89572#discussion_r528407848
X-GitHub-Login: rissson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -211,9 +281,29 @@ in
>          RestrictNamespaces = true;
>          LockPersonality = true;
>          RestrictSUIDSGID = true;
> +
> +        Restart = "always";

```
authoritative # [   12.742517] unbound[771]: [1606080723] unbound[771:0] error: can't bind socket: Cannot assign requested address for fd21::1 port 53
authoritative # [   12.745242] unbound[771]: [1606080723] unbound[771:0] fatal error: could not open ports
authoritative # [   12.753705] systemd[1]: unbound.service: Main process exited, code=exited, status=1/FAILURE
authoritative # [   12.760274] systemd[1]: unbound.service: Failed with result 'exit-code'.
authoritative # [   12.767436] systemd[1]: Failed to start Unbound recursive Domain Name Server.
authoritative # [   12.774673] systemd[1]: Reached target Host and Network Name Lookups.[   12.872069] 8021q: adding VLAN 0 to HW filter on device eth0
authoritative # 
authoritative # [   12.779442] dhcpcd[622]: eth0: waiting for carrier
authoritative # [   12.782018] dhcpcd[622]: eth0: carrier acquired
authoritative # [   12.803541] dhcpcd[622]: DUID 00:01:00:01:27:4d:95:53:52:54:00:12:34:56
authoritative # [   12.805385] dhcpcd[622]: eth0: IAID 00:12:34:56
authoritative # [   12.806970] dhcpcd[622]: eth0: adding address fe80::5054:ff:fe12:3456
```
According to the logs, `fd21::1` was already added before.
