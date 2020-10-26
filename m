From: "martijnjanssen" <martijnjanssen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: dns not working (reply from unexpected source)
Date: Mon, 26 Oct 2020 08:36:08 +0000
Message-ID: <98766.c716397376@nixpkgs.nixlore.dev>
In-Reply-To: <98766@nixpkgs.nixlore.dev>
References: <98766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98766#issuecomment-716397376
X-GitHub-Login: martijnjanssen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aditsachde Thanks for the response! I actually don't think opening ports by default is smart (and not the fix after all), since these are actually clearly defined in the k3s readme. What fixed it for me was adding:
```
networking.firewall.extraCommands = ''
  iptables -I INPUT 3 -s 10.42.0.0/16 -j ACCEPT
  iptables -I INPUT 3 -d 10.42.0.0/16 -j ACCEPT
'';
```

I found this solution in k3s issues where users were facing the same issue https://github.com/rancher/k3s/issues/977#issuecomment-552504848. I've checked, and without changing anything else, this is the fix for inter-pod communication. To check which ip to include in the route, the `ip route` command can help you determine which one it is. Here the `cni0` device is the k3s interface (I think, I am not very experienced with networking yet)
```
$ ip route
default via 192.168.1.1 dev enp1s0 proto dhcp src 192.168.1.3 metric 202 
10.42.0.0/24 dev cni0 proto kernel scope link src 10.42.0.1 
192.168.1.0/24 dev enp1s0 proto dhcp scope link src 192.168.1.3 metric 202
```
