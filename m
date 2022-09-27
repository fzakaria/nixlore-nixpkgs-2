From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewall: support SSDP
Date: Tue, 27 Sep 2022 17:23:22 +0000
Message-ID: <161328.c1259820933@nixpkgs.nixlore.dev>
In-Reply-To: <161328@nixpkgs.nixlore.dev>
References: <161328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161328#issuecomment-1259820933
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While doing this, I would appreciate if we could also add an option to allow multicast. Multicast is used to discover devices such as chromecasts on your network.

I have tried and somewhat succeded, but after a couple of rebuilds it seems broken :/.'

This is what I tried

```
{
  networking.firewall.extraCommands = ''
    iptables -I INPUT -m pkttype --pkt-type multicast -j ACCEPT
    iptables -A INPUT -m pkttype --pkt-type multicast -j ACCEPT
    iptables -I INPUT -p udp -m udp --match multiport --dports 1900,5353 -j ACCEPT
  '';
  networking.firewall.allowedTCPPorts = [
    8008 8009 8010
  ];
  networking.firewall.allowedUDPPorts = [
    1900 # should be outbound
    5353
  ];
    #iptables -I INPUT -m pkttype --pkt-type multicast -j ACCEPT
}
```
