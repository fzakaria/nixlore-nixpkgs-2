From: "hacklschorsch" <hacklschorsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Tue, 20 Feb 2024 17:03:26 +0000
Message-ID: <111852.c1954656069@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-1954656069
X-GitHub-Login: hacklschorsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://docs.docker.com/network/packet-filtering-firewalls/ has a couple of different solutions for this.

Setting `virtualisation.docker.daemon.settings = { ip = "127.0.0.1"; };` sets "the default bind address for containers" to localhost, making this less of a footgun.  Unfortunately this "doesn't have any effect on Swarm services. Swarm services are always exposed on the 0.0.0.0 network interface." (and `docker-compose` behaves the same).

Since I regularly use docker-compose, I additionally blocked external traffic in the Docker chain.
(If the [machine running Docker is also a router](https://docs.docker.com/network/packet-filtering-firewalls/#docker-on-a-router), you'll want to add rule(s) to not block legitimate traffic before the DROP rule - I leave these out here)
```nix
networking.firewall.extraCommands = ''
  iptables -N DOCKER-USER || true
  iptables -F DOCKER-USER
  iptables -A DOCKER-USER -i <external_iface> -m state --state RELATED,ESTABLISHED -j ACCEPT
  iptables -A DOCKER-USER -i <external-if> -j DROP
  iptables -A DOCKER-USER -j RETURN
'';
```
