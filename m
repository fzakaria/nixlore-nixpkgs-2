From: "456634" <456634@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: boot.initrd.network.wireguard options
Date: Wed, 16 Oct 2024 09:37:55 +0000
Message-ID: <141632.c2416269250@nixpkgs.nixlore.dev>
In-Reply-To: <141632@nixpkgs.nixlore.dev>
References: <141632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141632#issuecomment-2416269250
X-GitHub-Login: 456634
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @BeatLink for the config. I encountered some issues with it, but it's working for now, although I'm not entirely happy with it.


### systemd-networkd reports the error: 
`localhost systemd-networkd[204]: wg-unlock: netdev could not be created: Operation not supported`

This can be resolved by loading the kernel module: `boot.initrd.availableKernelModules = ["wireguard"];`

The package has been included in the kernel since 21.05+ (https://nixos.wiki/wiki/Linux_kernel#Custom_kernel_modules), so it doesn't need to be loaded separately as described in the Wiki:  https://nixos.wiki/wiki/WireGuard#Client_setup_3



###  wg-unlock also persists in stage 2 and blocks wireguard-wg0.service (same endpoint)

```
systemd[1]: Starting WireGuard Tunnel - wg0...
wireguard-wg0-start[981]: RTNETLINK answers: Address already in use
systemd[1]: wireguard-wg0.service: Main process exited, code=exited, status=2/INVALIDARGUMENT
systemd[1]: wireguard-wg0.service: Failed with result 'exit-code'.
systemd[1]: Failed to start WireGuard Tunnel - wg0.
```

I'm not quite sure why wg-unlock persists. As a workaround, I'm using a service that removes wg-unlock before wg0 starts:

```
systemd.services."kill-initrd-wg-unlock" = {
  description = "Kill initrd wg-unlock before wg0 starts (workaround)";
  before = ["wireguard-wg0.service"];
  serviceConfig = {
    Type = "oneshot";
    ExecStart = "${pkgs.iproute2}/bin/ip link del wg-unlock";
    RemainAfterExit = true;
  };
  wantedBy = ["multi-user.target"];
};
```

This doesn’t feel quite right, but maybe someone else here knows more.
