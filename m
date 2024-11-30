From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ethtool can't set options for coalesce or ring sizes
Date: Sat, 30 Nov 2024 01:57:19 +0000
Message-ID: <255759.c2508783373@nixpkgs.nixlore.dev>
In-Reply-To: <255759@nixpkgs.nixlore.dev>
References: <255759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255759#issuecomment-2508783373
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@KyleSanderson

TLDR Here's a systemd oneshot unit that will configure the NIC for you.
```
{ pkgs, ... }:
{
    systemd.services.ethtool-enp3s0f0 = {
    description = "ethtool-enp3s0f0";
    serviceConfig = {
        Type = "oneshot";
        User = "root";
        ExecStart = "${pkgs.ethtool}/bin/ethtool --set-ring enp3s0f0 rx 4096 tx 4096";
    };
    wantedBy = [ "multi-user.target" ];
    };
}

```
For others viewing this post, the reason this is an important feature is that most NICs default to small ring buffers.
```
[das@hp1:~/nixos/hp1]$ ethtool --show-ring enp3s0f0
Ring parameters for enp3s0f0:
Pre-set maximums:
RX:			4096
RX Mini:		n/a
RX Jumbo:		n/a
TX:			4096
TX push buff len:	n/a
Current hardware settings:
RX:			256                    <---- :( sad
RX Mini:		n/a
RX Jumbo:		n/a
TX:			256
RX Buf Len:		n/a
CQE Size:		n/a
TX Push:		off
RX Push:		off
TX push buff len:	n/a
TCP data split:		n/a
```
To improve performance, you want to do this:
```
[das@hp1:~/nixos/hp1]$ sudo ethtool --set-ring enp3s0f0 rx 4096 tx 4096
[sudo] password for das: 

[das@hp1:~/nixos/hp1]$ ethtool --show-ring enp3s0f0
Ring parameters for enp3s0f0:
Pre-set maximums:
RX:			4096            <---- woot woot!
RX Mini:		n/a
RX Jumbo:		n/a
TX:			4096
TX push buff len:	n/a
Current hardware settings:
RX:			4096            <---- woot woot!
RX Mini:		n/a
RX Jumbo:		n/a
TX:			4096
RX Buf Len:		n/a
CQE Size:		n/a
TX Push:		off
RX Push:		off
TX push buff len:	n/a
TCP data split:		n/a
```
A solution on Ubuntu is to do something like: /etc/systemd/system/ethtool.enp3s0f0.service
```
[Unit]
Description=ethtool_tweak
Before=network-pre.target

[Service]
ExecStart=/usr/sbin/ethtool --set-ring enp3s0f0 rx 4096 tx 4096
RemainAfterExit=true
Type=oneshot

[Install]
WantedBy=network.target

```
Therefore, I just tried to do the same thing with NixOS and it works:
```
{ pkgs, ... }:
{
    systemd.services.ethtool-enp3s0f0 = {
    description = "ethtool-enp3s0f0";
    serviceConfig = {
        Type = "oneshot";
        User = "root";
        ExecStart = "${pkgs.ethtool}/bin/ethtool --set-ring enp3s0f0 rx 4096 tx 4096";
    };
    wantedBy = [ "multi-user.target" ];
    };
}
```
The crappy thing about this is that you need to create one of these per NIC.  A nicer solution would be to <somehow> have a nix module that could do this, and it could take a list of NICs.

Hopefully this helps
