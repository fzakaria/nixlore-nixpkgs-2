From: "chrisportela" <chrisportela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot forward ports; iptables does not recognize `--to-destination` option
Date: Sun, 25 Apr 2021 02:32:53 +0000
Message-ID: <120069.c826224017@nixpkgs.nixlore.dev>
In-Reply-To: <120069@nixpkgs.nixlore.dev>
References: <120069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120069#issuecomment-826224017
X-GitHub-Login: chrisportela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yea I realize that. I do still appreciate the help. From what I could see the file looks like it's using the argument correctly. I had similar issues trying to setup cake which required a specific kernel module.

I will try not using the hardened version. I think that has been a source of a ton of problems. If possible it'd be nice to figure things out while still using that.

Here is what was in that file for me
```
#! /nix/store/9ywr69qi622lrmx5nn88gk8jpmihy0dz-bash-4.4-p23/bin/bash -e
# Helper command to manipulate both the IPv4 and IPv6 tables.
ip46tables() {
  iptables -w "$@"
  ip6tables -w "$@"

}


# Flush the old firewall rules.  !!! Ideally, updating the
# firewall would be atomic.  Apparently that's possible
# with iptables-restore.
ip46tables -D INPUT -j nixos-fw 2> /dev/null || true
for chain in nixos-fw nixos-fw-accept nixos-fw-log-refuse nixos-fw-refuse; do
  ip46tables -F "$chain" 2> /dev/null || true
  ip46tables -X "$chain" 2> /dev/null || true
done


# The "nixos-fw-accept" chain just accepts packets.
ip46tables -N nixos-fw-accept
ip46tables -A nixos-fw-accept -j ACCEPT


# The "nixos-fw-refuse" chain rejects or drops packets.
ip46tables -N nixos-fw-refuse

ip46tables -A nixos-fw-refuse -j DROP



# The "nixos-fw-log-refuse" chain performs logging, then
# jumps to the "nixos-fw-refuse" chain.
ip46tables -N nixos-fw-log-refuse

ip46tables -A nixos-fw-log-refuse -p tcp --syn -j LOG --log-level info --log-prefix "refused connection: "


ip46tables -A nixos-fw-log-refuse -m pkttype ! --pkt-type unicast -j nixos-fw-refuse

ip46tables -A nixos-fw-log-refuse -j nixos-fw-refuse


# The "nixos-fw" chain does the actual work.
ip46tables -N nixos-fw

# Clean up rpfilter rules
ip46tables -t raw -D PREROUTING -j nixos-fw-rpfilter 2> /dev/null || true
ip46tables -t raw -F nixos-fw-rpfilter 2> /dev/null || true
ip46tables -t raw -X nixos-fw-rpfilter 2> /dev/null || true

# Perform a reverse-path test to refuse spoofers
# For now, we just drop, as the raw table doesn't have a log-refuse yet
ip46tables -t raw -N nixos-fw-rpfilter 2> /dev/null || true
ip46tables -t raw -A nixos-fw-rpfilter -m rpfilter --validmark  -j RETURN

# Allows this host to act as a DHCP4 client without first having to use APIPA
iptables -t raw -A nixos-fw-rpfilter -p udp --sport 67 --dport 68 -j RETURN

# Allows this host to act as a DHCPv4 server
iptables -t raw -A nixos-fw-rpfilter -s 0.0.0.0 -d 255.255.255.255 -p udp --sport 68 --dport 67 -j RETURN


ip46tables -t raw -A nixos-fw-rpfilter -j DROP

ip46tables -t raw -A PREROUTING -j nixos-fw-rpfilter


# Accept all traffic on the trusted interfaces.
ip46tables -A nixos-fw -i lo -j nixos-fw-accept


# Accept packets from established or related connections.
ip46tables -A nixos-fw -m conntrack --ctstate ESTABLISHED,RELATED -j nixos-fw-accept

# Accept connections to the allowed TCP ports.
ip46tables -A nixos-fw -p tcp --dport 53 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 80 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 443 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 6789 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 8080 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 8443 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 8843 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 8880 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 13443 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p tcp --dport 22 -j nixos-fw-accept 
ip46tables -A nixos-fw -p tcp --dport 13443 -j nixos-fw-accept 
ip46tables -A nixos-fw -p tcp --dport 13443 -j nixos-fw-accept -i enp1s0


# Accept connections to the allowed TCP port ranges.


# Accept packets on the allowed UDP ports.
ip46tables -A nixos-fw -p udp --dport 53 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p udp --dport 3478 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p udp --dport 10001 -j nixos-fw-accept -i br0
ip46tables -A nixos-fw -p udp --dport 41641 -j nixos-fw-accept 


# Accept packets on the allowed UDP port ranges.
ip46tables -A nixos-fw -p udp --dport 67:68 -j nixos-fw-accept -i br0


# Accept IPv4 multicast.  Not a big security risk since
# probably nobody is listening anyway.
#iptables -A nixos-fw -d 224.0.0.0/4 -j nixos-fw-accept

# Optionally respond to ICMPv4 pings.
iptables -w -A nixos-fw -p icmp --icmp-type echo-request -j nixos-fw-accept


# Accept all ICMPv6 messages except redirects and node
# information queries (type 139).  See RFC 4890, section
# 4.4.
ip6tables -A nixos-fw -p icmpv6 --icmpv6-type redirect -j DROP
ip6tables -A nixos-fw -p icmpv6 --icmpv6-type 139 -j DROP
ip6tables -A nixos-fw -p icmpv6 -j nixos-fw-accept

# Allow this host to act as a DHCPv6 client
ip6tables -A nixos-fw -d fe80::/64 -p udp --dport 546 -j nixos-fw-accept


# Helper command to manipulate both the IPv4 and IPv6 tables.
ip46tables() {
  iptables -w "$@"
  ip6tables -w "$@"

}

ip46tables -w -t nat -D PREROUTING -j nixos-nat-pre 2>/dev/null|| true
ip46tables -w -t nat -F nixos-nat-pre 2>/dev/null || true
ip46tables -w -t nat -X nixos-nat-pre 2>/dev/null || true
ip46tables -w -t nat -D POSTROUTING -j nixos-nat-post 2>/dev/null || true
ip46tables -w -t nat -F nixos-nat-post 2>/dev/null || true
ip46tables -w -t nat -X nixos-nat-post 2>/dev/null || true
ip46tables -w -t nat -D OUTPUT -j nixos-nat-out 2>/dev/null || true
ip46tables -w -t nat -F nixos-nat-out 2>/dev/null || true
ip46tables -w -t nat -X nixos-nat-out 2>/dev/null || true



iptables -A FORWARD -m conntrack --ctstate RELATED,ESTABLISHED -j ACCEPT
iptables -A FORWARD -i br0 -o enp1s0 -j ACCEPT
tc qdisc replace dev enp1s0 root cake besteffort autorate-ingress bandwidth 1000mbit lan ingress dual-dsthost ethernet
# tc qdisc replace dev br0 root cake besteffort autorate-ingress bandwidth 1000mbit lan dual-dsthost ethernet
# tc qdisc add dev enp1s0 handle 1: root cake besteffort autorate-ingress bandwidth $BANDWIDTH internet ingress dual-dsthost ethernet

# Helper command to manipulate both the IPv4 and IPv6 tables.
ip46tables() {
  iptables -w "$@"
  ip6tables -w "$@"

}

# Create subchain where we store rules
ip46tables -w -t nat -N nixos-nat-pre
ip46tables -w -t nat -N nixos-nat-post
ip46tables -w -t nat -N nixos-nat-out

# We can't match on incoming interface in POSTROUTING, so
# mark packets coming from the internal interfaces.
iptables -w -t nat -A nixos-nat-pre \
  -i 'br0' -j MARK --set-mark 1
iptables -w -t nat -A nixos-nat-pre \
  -i 'tailscale0' -j MARK --set-mark 1


# NAT the marked packets.
iptables -w -t nat -A nixos-nat-post -m mark --mark 1 \
  -o enp1s0 -j MASQUERADE


# NAT packets coming from the internal IPs.


# NAT from external ports to internal ports.
iptables -w -t nat -A nixos-nat-pre \
  -i enp1s0 -p tcp \
  --dport 13443 \
  -j DNAT --to-destination 192.168.3.10:13443








# Append our chains to the nat tables
ip46tables -w -t nat -A PREROUTING -j nixos-nat-pre
ip46tables -w -t nat -A POSTROUTING -j nixos-nat-post
ip46tables -w -t nat -A OUTPUT -j nixos-nat-out


# Reject/drop everything else.
ip46tables -A nixos-fw -j nixos-fw-log-refuse


# Enable the firewall.
ip46tables -A INPUT -j nixos-fw
```
