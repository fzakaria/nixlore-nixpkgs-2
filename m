From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: firewall: support SSDP
Date: Tue, 22 Feb 2022 07:43:05 +0000
Message-ID: <161328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161328
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to control my Sonos system and it's hard to configure the firewall to allow this. I propose that we add a setting like `allowSsdp` to the firewall.

I currently have these rules to make it work:

```nix
{
  networking.firewall.allowedTCPPorts = [
    # Sonos
    1400
  ];

  # support SSDP https://serverfault.com/a/911286/9166
  networking.firewall.extraPackages = [ pkgs.ipset ];
  networking.firewall.extraCommands = ''
    if ! ipset --quiet list upnp; then
      ipset create upnp hash:ip,port timeout 3
    fi
    iptables -A OUTPUT -d 239.255.255.250/32 -p udp -m udp --dport 1900 -j SET --add-set upnp src,src --exist
    iptables -A nixos-fw -p udp -m set --match-set upnp dst,dst -j nixos-fw-accept
  '';
}
```

This creates a 3-second memory for multicast SSDP UDP traffic that was initiated from the system, to allow UDP answers back in.

There's no nixos-fw-output chain, how about adding that? Right now the OUTPUT rule gets inserted on every firewall start, because I'm not sure how to replace exactly that rule.

Is this something that could go in the firewall module, or is that too specific?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/161328
