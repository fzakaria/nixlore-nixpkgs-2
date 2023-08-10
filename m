From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: port forwarding not working, trying to forward to a libvirtd VM
Date: Thu, 10 Aug 2023 12:57:54 +0000
Message-ID: <248346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248346
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to forward some ports to a VM that runs my valheim server that I imported into libvirtd
networking = {
    firewall = {
      enable = true;
      allowedTCPPorts = [ 80 443];
      allowedUDPPorts = [ 2456 2457 ];
      extraCommands = ''
       iptables -t nat -A POSTROUTING -d 192.168.122.5 -p udp -m udp --dport 2456 -j MASQUERADE;
       iptables -t nat -A POSTROUTING -d 192.168.122.5 -p udp -m udp --dport 2457 -j MASQUERADE;
      '';
    };
    nat = {
      enable = true;
      internalInterfaces = [ "virbr0" ];
      externalInterface = "enp42s0";
      forwardPorts = [
        {
          sourcePort = 2456;
          proto = "udp";
          destination = "192.168.122.5:2456";
        }
        {
         sourcePort = 2457;
          proto = "udp";
          destination = "192.168.122.5:2457";
        }
      ];
    };
  };

Tried following instructions @ https://nixos.wiki/wiki/Networking under port forwarding, it is not hitting my vm.

When I run my VM via this script, things work as expected

#!/usr/bin/env bash

qemu-system-x86_64 \
        --enable-kvm \
        -cpu host \
        -smp 4 \
        -m 4G \
        -nic user,hostfwd=tcp::60022-:22,hostfwd=udp::2456-:2456,hostfwd=udp::2457-:2457 \
        -nographic \
        /home/victor/vm/valheim.qcow2


However when using libvirtd and this port forwarding mechanism it doesn't work as expected.

This is formatted better on this reddit post: https://old.reddit.com/r/NixOS/comments/15n9ihv/nixos_port_forwarding_from_host_to_libvirt_vm/

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248346
