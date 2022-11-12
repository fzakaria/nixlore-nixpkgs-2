From: "jacob-swanson" <jacob-swanson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Podman dnsname not working for default network
Date: Sat, 12 Nov 2022 14:46:45 +0000
Message-ID: <200730.c1312497907@nixpkgs.nixlore.dev>
In-Reply-To: <200730@nixpkgs.nixlore.dev>
References: <200730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200730#issuecomment-1312497907
X-GitHub-Login: jacob-swanson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for trying to reproduce the problem.

I found a workaround for getting dnsname working on the default network.

I noticed that, for the `foobar` network I created, `/root/.config/cni/net.d/foobar.conflist` gets created. Then I copied `/etc/cni/net.d/87-podman-bridge.conflist` into that folder, then dns started working on the default network.
```
cp /etc/cni/net.d/87-podman-bridge.conflist /root/.config/cni/net.d/
podman system reset
reboot
```
