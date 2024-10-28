From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networking.interfaces.<name>.ipv4.routes makes network-addresses-<name>.service fail on boot
Date: Mon, 28 Oct 2024 21:39:12 +0000
Message-ID: <162260.c2442683079@nixpkgs.nixlore.dev>
In-Reply-To: <162260@nixpkgs.nixlore.dev>
References: <162260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162260#issuecomment-2442683079
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have a similar problem without any DHCP going on with my interface.
```nix
networking.useDHCP = false;
networking.interfaces.eno0.ipv4.addresses = [
  { address = "192.168.2.7"; prefixLength = 24; }
  { address = "192.168.178.7"; prefixLength = 24; }
];
networking.interfaces.eno2.useDHCP = true;
networking.defaultGateway = { address = "192.168.2.1"; interface = "eno0"; };
networking.nameservers = [ "8.8.8.8" ];

services.avahi = {
  enable = true;
  nssmdns4 = true; # allows pinging *.local from this machine
  publish = {
    enable = true;
    addresses = true;
    workstation = true;
  };
};
```
`eno1` (the one where I enabled DHCP) is unplugged, only `eno0` is plugged in.

`journalctl -u network-setup.service -u network-addresses-eno0 -u network-addresses-eno1 -e -o short-iso-precise`
```
2024-10-28T20:01:00.131222+00:00 hp2 systemd[1]: Starting Address configuration of eno1...
2024-10-28T20:01:00.493550+00:00 hp2 network-addresses-eno1-start[1221]: adding address 192.168.2.7/24... done
2024-10-28T20:01:00.497269+00:00 hp2 network-addresses-eno1-start[1221]: adding address 192.168.178.7/24... done
2024-10-28T20:01:00.536229+00:00 hp2 systemd[1]: Finished Address configuration of eno1.
2024-10-28T20:01:00.549579+00:00 hp2 systemd[1]: Starting Networking Setup...
2024-10-28T20:01:00.689165+00:00 hp2 network-setup-start[1345]: /nix/store/7q2mbw2if5137nad7g05sbalz9i35hfl-openresolv-3.13.2/libexec/resolvconf/libc.d/avahi-daemon: line 31: kill: (1051) - No such process
2024-10-28T20:01:00.718102+00:00 hp2 systemd[1]: network-setup.service: Main process exited, code=exited, status=1/FAILURE
2024-10-28T20:01:00.718322+00:00 hp2 systemd[1]: network-setup.service: Failed with result 'exit-code'.
2024-10-28T20:01:00.736289+00:00 hp2 systemd[1]: Failed to start Networking Setup.
```
I'm wondering if NixOS would need this to declare the correct order:
```nix
  systemd.services."network-setup".after = [
    "network-addresses-${ethernetInterfaceName}.service"
  ];
```
That said, from the logs above, it already looks like the ordre was correct.
Did `network-setup.service: Failed with result 'exit-code'.` just happen because of that `avahi` kill error?

Output including `avahi`:
```
2024-10-28T20:00:59.228147+00:00 hp2 systemd[1]: Starting Avahi mDNS/DNS-SD Stack...
2024-10-28T20:00:59.819708+00:00 hp2 avahi-daemon[1051]: Found user 'avahi' (UID 998) and group 'avahi' (GID 999).
2024-10-28T20:00:59.870994+00:00 hp2 avahi-daemon[1051]: Successfully dropped root privileges.
2024-10-28T20:00:59.871116+00:00 hp2 avahi-daemon[1051]: avahi-daemon 0.8 starting up.
2024-10-28T20:00:59.958535+00:00 hp2 systemd[1]: avahi-daemon.service: Deactivated successfully.
2024-10-28T20:00:59.962169+00:00 hp2 systemd[1]: Started Avahi mDNS/DNS-SD Stack.
2024-10-28T20:01:00.131222+00:00 hp2 systemd[1]: Starting Address configuration of eno1...
2024-10-28T20:01:00.493550+00:00 hp2 network-addresses-eno1-start[1221]: adding address 192.168.2.7/24... done
2024-10-28T20:01:00.497269+00:00 hp2 network-addresses-eno1-start[1221]: adding address 192.168.178.7/24... done
2024-10-28T20:01:00.536229+00:00 hp2 systemd[1]: Finished Address configuration of eno1.
2024-10-28T20:01:00.549579+00:00 hp2 systemd[1]: Starting Networking Setup...
2024-10-28T20:01:00.689165+00:00 hp2 network-setup-start[1345]: /nix/store/7q2mbw2if5137nad7g05sbalz9i35hfl-openresolv-3.13.2/libexec/resolvconf/libc.d/avahi-daemon: line 31: kill: (1051) - No such process
2024-10-28T20:01:00.718102+00:00 hp2 systemd[1]: network-setup.service: Main process exited, code=exited, status=1/FAILURE
2024-10-28T20:01:00.718322+00:00 hp2 systemd[1]: network-setup.service: Failed with result 'exit-code'.
2024-10-28T20:01:00.736289+00:00 hp2 systemd[1]: Failed to start Networking Setup.
```
---

It's certainly a bit frustrating that basic static IP configuration doesn't work reliably after all those years.
