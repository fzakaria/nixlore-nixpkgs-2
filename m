From: "dezren39" <dezren39@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: path '/nix/store/7a47nbg3myjqfl6r89ifr6yz3y04nk25-libidn2-2.3.4-bin' is not valid
Date: Sat, 30 Sep 2023 03:27:04 +0000
Message-ID: <257888.c1741645464@nixpkgs.nixlore.dev>
In-Reply-To: <257888@nixpkgs.nixlore.dev>
References: <257888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/257888#issuecomment-1741645464
X-GitHub-Login: dezren39
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Using this tip fixed this problem to me [NixOS/nix#9052 (comment)](https://github.com/NixOS/nix/issues/9052#issuecomment-1740111801)

yes, this issue was worked around for me with the following:
```
nix copy --from https://cache.nixos.org /nix/store/7a47nbg3myjqfl6r89ifr6yz3y04nk25-libidn2-2.3.4-bin
nix copy --from https://cache.nixos.org /nix/store/j7rz908lznabmbk751h7f64679vg8xyp-libidn2-2.3.4-dev
nix copy --from https://cache.nixos.org /nix/store/52k8rqihijagzc2lkv17f4lw9kmh4ki6-gnugrep-3.11-info
nix copy --from https://cache.nixos.org /nix/store/p3jf6ra7kim5liqyb8gg2zqx7jijaq1f-libcap-2.69-doc
nix copy --from https://cache.nixos.org /nix/store/pw7x6anb0k3a29clpp14r3w3nakh3clj-coreutils-9.3-info
nix copy --from https://cache.nixos.org /nix/store/ka4ibvysmlqwlzda1v44g45lklwmsbby-bash-interactive-5.2-p15-doc
nix copy --from https://cache.nixos.org /nix/store/7x5yf5nz65g6lvib0yjwxv0ka33244dp-bash-interactive-5.2-p15-info
nix copy --from https://cache.nixos.org /nix/store/p4s4248yl9j1pvwjmbvk50lw8y4pi2np-bash-interactive-5.2-p15-man
nix copy --from https://cache.nixos.org /nix/store/2kcx2mhmvs65aw52cgpjbby55zn0akvn-e2fsprogs-1.47.0-info     
nix copy --from https://cache.nixos.org /nix/store/fg217vk63v353y9sqg537f2vjacyqwln-e2fsprogs-1.47.0-man
nix copy --from https://cache.nixos.org /nix/store/jixr91n370igivmbnnmq40xnxvla02zd-findutils-4.9.0-info
```
sharing for those looking for a quick solution that land here.
ymmv depending on your exact issues.
