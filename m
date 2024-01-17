From: "nrbray" <nrbray@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Attributes missing from module systemd.network
Date: Wed, 17 Jan 2024 21:35:57 +0000
Message-ID: <186984.c1896863154@nixpkgs.nixlore.dev>
In-Reply-To: <186984@nixpkgs.nixlore.dev>
References: <186984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186984#issuecomment-1896863154
X-GitHub-Login: nrbray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have found that neither of the following have the required effect:
```nix
systemd.network.networks.wg0.networkConfig.IPForward = true;
systemd.network.networks.wg0.networkConfig.IPForward = "ip4";
```
giving
```
# cat /proc/sys/net/ipv4/ip_forward
0
```
whereas, using this in the same module instead:
```nix
boot.kernel.sysctl."net.ipv4.ip_forward" = 1;
```
gives
```
cat /proc/sys/net/ipv4/ip_forward
1
```
