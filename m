From: "ramiuslr" <ramiuslr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cni: Cannot use it as nomad plugin
Date: Sat, 05 Aug 2023 17:50:23 +0000
Message-ID: <247218.c1666564326@nixpkgs.nixlore.dev>
In-Reply-To: <247218@nixpkgs.nixlore.dev>
References: <247218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247218#issuecomment-1666564326
X-GitHub-Login: ramiuslr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm sorry, I missed that #95175.
But in order to get it working, I needed to install it manually, with the following command:
```bash
curl -L -o cni-plugins.tgz "https://github.com/containernetworking/plugins/releases/download/v1.0.0/cni-plugins-linux-$( [ $(uname -m) = aarch64 ] && echo arm64 || echo amd64)"-v1.0.0.tgz &&   sudo mkdir -p /opt/cni/bin &&   sudo tar -C /opt/cni/bin -xzf cni-plugins.tgz
```

Is there an other method, using declarative package management ?

The problem is when I install `cni-plugins` via system config (eg. `configuration.nix`), the binaries are located in the nix store, and I guess it is not a good idea to put the real nix-store path into `cni_path` ;-).
