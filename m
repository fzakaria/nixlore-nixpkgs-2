From: "dinvlad" <dinvlad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker bypasses NixOS firewall exposing ports on the external interface
Date: Sat, 01 Mar 2025 03:21:50 +0000
Message-ID: <111852.c2691894537@nixpkgs.nixlore.dev>
In-Reply-To: <111852@nixpkgs.nixlore.dev>
References: <111852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111852#issuecomment-2691894537
X-GitHub-Login: dinvlad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this issue might be affecting even Docker network isolation, sadly - namely, Docker only adds one network to `DOCKER-ISOLATION-STAGE-1/2` chains, thus breaking isolation between different networks. I wonder how we could troubleshoot such issues..

EDIT: I might've found a workaround with these 2 rules to restore this isolation:
```
# allow inter-network traffic
iptables -A DOCKER-USER -m physdev --physdev-is-bridged -j ACCEPT

# drop inter-network traffic
iptables -A DOCKER-USER -i br-+ -o br-+ -j DROP
```
