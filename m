From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] network-interfaces: restrict ipv6 udev rules
Date: Thu, 06 Jul 2023 16:01:26 +0000
Message-ID: <240295.r1516868725@nixpkgs.nixlore.dev>
In-Reply-To: <240295@nixpkgs.nixlore.dev>
References: <240295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240295#pullrequestreview-1516868725
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Tested with 
```
  networking.tempAddress = "default";
  networking.interfaces.lo.tempAddress = "disabled";
```
It seems to be working as expected:
```
# sysctl net.ipv6.conf | grep tempaddr
net.ipv6.conf.default.use_tempaddr = 2
net.ipv6.conf.lo.use_tempaddr = 0
net.ipv6.conf.wlan0.use_tempaddr = 2
```
 Thank you.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
