From: "arne-rusek" <arne-rusek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Fri, 26 Feb 2021 10:00:33 +0000
Message-ID: <111852.c786543067@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-786543067
X-GitHub-Login: arne-rusek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've worked around this using  `extraCommands` in firewall config (docker-way to filter container traffic is to use `DOCKER-USER` chain):
```
iptables -N DOCKER-USER || true
iptables -F DOCKER-USER
iptables -A DOCKER-USER -i <external_iface> -m state --state RELATED,ESTABLISHED -j ACCEPT
iptables -A DOCKER-USER -i <external_iface> -j DROP
```
This allows traffic originating from container to work but connectivity from outside is filtered.

I'm a total nixos newbie but having something similar by default when firewall is enabled and docker installed and adding rules based on some options etc would allow people to use docker safely?
