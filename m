From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firewall: support SSDP
Date: Fri, 16 May 2025 20:10:59 +0000
Message-ID: <161328.c2887592635@nixpkgs.nixlore.dev>
In-Reply-To: <161328@nixpkgs.nixlore.dev>
References: <161328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161328#issuecomment-2887592635
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like upnp is still broken when firewall is on.

This worked for me, but I think it should be solved at nixpkgs level, not adhoc, it's a basic functionality.

```

      networking = {
        firewall = {
          enable = true;
          allowedUDPPorts = [ 1900 ];

          extraPackages = [ pkgs.ipset ];
          extraCommands = ''
            set -xe
            function apply_if_not_yet() {
              cmd=$1
              shift
              shift
              $cmd -C $* >/dev/null 2>&1 || \
                $cmd -A $*
            }

            ipset list upnp >/dev/null 2>&1 || ipset create upnp hash:ip,port timeout 3
            apply_if_not_yet iptables -A OUTPUT -p udp -m udp --dport 1900 -j SET --add-set upnp src,src --exist
            apply_if_not_yet iptables -A INPUT -p udp -m set --match-set upnp dst,dst -j ACCEPT

            ipset list upnp6 >/dev/null 2>&1 || ipset create upnp6 hash:ip,port family inet6 timeout 3
            apply_if_not_yet ip6tables -A OUTPUT -p udp -m udp --dport 1900 -j SET --add-set upnp6 src,src --exist
            apply_if_not_yet ip6tables -A INPUT -p udp -m set --match-set upnp6 dst,dst -j ACCEPT
          '';
        };
      };
```
