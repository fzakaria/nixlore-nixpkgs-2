From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: DNS does not work with Raspberri Pi as k3s agent
Date: Tue, 31 May 2022 16:46:55 +0000
Message-ID: <175513.c1142377185@nixpkgs.nixlore.dev>
In-Reply-To: <175513@nixpkgs.nixlore.dev>
References: <175513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175513#issuecomment-1142377185
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this might be firewall related.

Can you see if:

```
networking.firewall.trustedInterfaces = [ "cni0" "flannel.1" ];
networking.firewall.extraCommands = ''
    iptables -A nixos-fw -p tcp --source 192.168.1.0/24 -m udp --dport 8472 -j nixos-fw-accept
'';
```

makes a difference, or if that doesn't, whether temporarily disabling the firewall does (assuming you can safely do that experiment)?

The above flannel vxlan port is taken from https://rancher.com/docs/k3s/latest/en/installation/installation-requirements/#networking

The k3s module doesn't do any firewall setup, even though it really should by default... but before going off into any weeds there, let's verify that is the issue, and that it's not something else.

(thanks for trying the module and reporting this issue btw!)
