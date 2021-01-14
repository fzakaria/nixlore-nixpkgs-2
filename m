From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Using Docker on AWS EC2 breaks EC2 metadata route because of DHCP
Date: Thu, 14 Jan 2021 18:21:11 +0000
Message-ID: <109389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109389
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a workaround, scroll down a bit.

## Issue description

On NixOS 20.09 running on an AWS machine, if you configure

```
virtualisation.docker.enable = true;
```

and start a container (e.g. `docker run redis`), then after 8 seconds any connection to the EC2 metadata service will break with `No route to host`.

## How the error manifests

You may see the error as:

* The `ec2-metadata` tool from PR #108804 will fail with:
    ```
    # ec2-metadata 
    [ERROR] Could not get IMDSv2 token. Instance Metadata might have been disabled or this is not an EC2 instance.
    ```
*  `curl 'http://169.254.169.254'` will fail with `No route to host`.

## Explanation

`route -n` will show an entry:

```
Destination     Gateway         Genmask         Flags Metric Ref    Use Iface
169.254.0.0     0.0.0.0         255.255.0.0     U     205    0        0 veth2c043f2
```

This route is why we get `No route to host`.

Where `veth8402269` (`veth` plus some number) is the docker container's interface; there's one for each running container.

`journalctl -f` (while starting a container) shows that `dhcpcd` is assinging the bad route:

```
17:37:49 test-i-0e8e4c4de839503ae dhcpcd[960]: veth8402269: soliciting a DHCP lease
17:37:54 test-i-0e8e4c4de839503ae dhcpcd[960]: veth8402269: probing for an IPv4LL address
17:37:58 test-i-0e8e4c4de839503ae dhcpcd[960]: veth8402269: using IPv4LL address 169.254.33.249
17:37:58 test-i-0e8e4c4de839503ae dhcpcd[960]: veth8402269: adding route to 169.254.0.0/16
```

I believe that `dhcpcd` should not run on this `veth` interface.

The `dhcpcd` module has a `denyinterfaces` list to exclude virtual adapters:

https://github.com/NixOS/nixpkgs/blob/80badc893dca2fc5196a5664473b187d9e9cfca9/nixos/modules/services/networking/dhcpcd.nix#L54-L57

`veth*` was added to the deny list in 2012 by @peti: https://github.com/NixOS/nixpkgs/commit/8b841505ff16054f87be6f760d3ce7f1efb9e27b

But shortly afterwards reverted by @edolstra: https://github.com/NixOS/nixpkgs/commit/be189991e0fc973cca908fa44955a6374504da84 because `stan` apparently also created `veth` interfaces for which DHCP made sense.


## Workaround

```nix
{
  networking.dhcpcd.denyInterfaces = [ "veth*" ];
}
```


## What to do to make it work out of the box?

Currently installing Docker on an EC2 NixOS machine out-of-the-box breaks all AWS tooling that uses the EC2 metadata service.

* Should `veth*` be added to the `denyinterfaces` by default?
* Should the docker module do it instead?
* Should it be default on EC2?
* Should we suggest a default config that disables general DHCP on EC2 and sets it explicitly for the relevant interfaces?

CCing some people that have modified those respective parts in the past, or the Docker module's networking stuff, or the [`ec2-metadata-fetcher.nix`](https://github.com/NixOS/nixpkgs/blob/2416b9da70719402edd473b0bc26bd879c6a6a9c/nixos/modules/virtualisation/ec2-metadata-fetcher.nix) who might know more:

@edolstra @peti @wkennington @fpletz @flokli @bachp @Mic92 @endgame @grahamc @nlewo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/109389
