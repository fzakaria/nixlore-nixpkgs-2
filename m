From: "aditsachde" <aditsachde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: dns not working (reply from unexpected source)
Date: Thu, 22 Oct 2020 20:57:05 +0000
Message-ID: <98766.c714757707@nixpkgs.nixlore.dev>
In-Reply-To: <98766@nixpkgs.nixlore.dev>
References: <98766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98766#issuecomment-714757707
X-GitHub-Login: aditsachde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's actually a couple of issues with networking and the k3s package.

1. The issue reported above, which is solved by `modprobe br_netfilter`. This needs to be added to `boot.kernelModules`.

2. If the firewall is off, `ip_conntrack` is not automatically loaded. k3s tries to activate it but can fail. @DavHau provided a fix in #98743. (It might also be useful to add `iptables` to the list of dependencies, as having the iptables utility makes networking much easier to debug, and if the firewall is disabled, it is uninstalled.)

3. The k3s logs have messages about kube-proxy wanting to activate `ip_vs`, `ip_vs_rr`, `ip_vs_wrr`, and `ip_vs_sh`, with messages similar to `Failed to load kernel module ip_vs with modprobe. You can ignore this message when kube-proxy is running inside container without mounting /lib/modules`. I activated these just in case, as k3s does not run kube-proxy inside a container.

4. Finally, when I tried to use the prebuilt k3s binary, I also had to `modprobe overlay`, as containerd depended on it. I **think** this isn't an issue here, as containerd seems to correctly activate it, but I added it to my `boot.kernelModules` regardless, just in case.

The k3s derivation as a whole and works nicely and is much better than naively using the prebuilt k3s binary. There are just a couple edge cases with networking that mostly boil down to kernel module issues. 

/cc @euank
