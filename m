From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/k3s: `exec: "k3s-server": cannot run executable found relative to current directory` with k3s_1_26
Date: Thu, 30 Mar 2023 05:45:37 +0000
Message-ID: <223766.c1489732864@nixpkgs.nixlore.dev>
In-Reply-To: <223766@nixpkgs.nixlore.dev>
References: <223766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223766#issuecomment-1489732864
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce using nixos/tests/k3s/single-node.nix.

`"-disable=traefik"` is wrong.

`"--disable=traefik"` or `"--disable" "traefik"` are OK.

so, sorry for the noise. and thank you very much for the quick replies.

and if you are on a bug killing spree, I also have this in my config:

```nix
{
  # https://github.com/NixOS/nixpkgs/issues/98766
  boot.kernelModules = [ "br_netfilter" "ip_conntrack" "ip_vs" "ip_vs_rr" "ip_vs_wrr" "ip_vs_sh" "overlay" ];
  networking.firewall.extraCommands = ''
    iptables -A INPUT -i cni+ -j ACCEPT
  '';
}
```
