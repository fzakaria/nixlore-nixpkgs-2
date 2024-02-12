From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia GPU support broken in LXC/LXD
Date: Mon, 12 Feb 2024 13:17:15 +0000
Message-ID: <161431.c1938663719@nixpkgs.nixlore.dev>
In-Reply-To: <161431@nixpkgs.nixlore.dev>
References: <161431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161431#issuecomment-1938663719
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like incus (and lxd) will try to find `nvidia-container-cli` in the path. There's no need to modify the source recompile the unwrapped version. You could try something like this, but I haven't tested it.

```
systemd.services.lxd.path = [ pkgs.libnvidia-container ];
```

Ideally this should just be added to the wrapper or as a module option. Feel free to submit a PR or stop by #lxc:nixos.org to discuss.
