From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dnsmasq unable to restart after nixos-rebuild switch
Date: Tue, 08 Jun 2021 08:11:40 +0000
Message-ID: <126177.c856557854@nixpkgs.nixlore.dev>
In-Reply-To: <126177@nixpkgs.nixlore.dev>
References: <126177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126177#issuecomment-856557854
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By using this config:
```
listen-address=127.0.0.1
domain-needed
bogus-priv
cache-size=10000
local-ttl=300
```
Instead of this:
```
listen-address=::1,127.0.0.1
domain-needed
bogus-priv
cache-size=10000
local-ttl=300
```
It appears to work, as they now run along side one another:
```
 > sudo netstat -lpntu | grep 53 
tcp        0      0 0.0.0.0:53              0.0.0.0:*               LISTEN      432893/dnsmasq      
udp        0      0 0.0.0.0:53              0.0.0.0:*                           432893/dnsmasq      
udp        0      0 192.168.122.1:53        0.0.0.0:*                           427688/dnsmasq   
```
I guess in my case I don't have to listen on `::1`, but not sure how this would be solved if I wanted to.

Hopefully this helps someone.
