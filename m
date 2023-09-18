From: "KyleSanderson" <KyleSanderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: k3s: data corruption on ordinary system shutdown
Date: Mon, 18 Sep 2023 04:28:02 +0000
Message-ID: <255783.c1722737903@nixpkgs.nixlore.dev>
In-Reply-To: <255783@nixpkgs.nixlore.dev>
References: <255783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255783#issuecomment-1722737903
X-GitHub-Login: KyleSanderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you provide a little more information about this? Is this a nixos bug, or a k3s/containerd/something-else bug?
> 
> Looking upstream at the [k3s.service](https://github.com/k3s-io/k3s/blob/550dd0578f79882e1a78d8468fdbefa95faa145c/k3s.service#L13) they ship, I see no `ExecStop` or such, which is the main thing that makes me question if this is NixOS specific.

That is correct, I've had to update this on Ubuntu. It's not a native package there, though.

> I also haven't observed issues here. I haven't yet seen anything I'd consider data-loss or corruption when shutting down (or just yanking the power cord) on my machines running k3s.
> 
> So, to try and ask some clarifying questions:
> 
> 1. What state/data are you referring to? The k3s state (i.e. the info about what pods should be running, etc, stored in sqlite or etcd by k3s)? The state of specific pods or containers?

The containers all operate as if they crashed, with sqlite taking the brunt of the damage. Same goes with applications reporting back their network state on shutdown, which cannot happen when this corruption happens.

> 2. If k3s state, what datastore, and is the datastore saved on a separate disk (i.e. `/var/lib/rancher` or such isn't on your root filesystem)? What's the underlying filesystem?

Local xfs disk.

> 3. If it's container's state, what volume plugin, and again is it a separate filesystem they're stored on? What's the underlying filesystem?

(Different) local xfs disks.
