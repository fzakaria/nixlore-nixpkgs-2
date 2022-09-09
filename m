From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes + podman/cri-o: dependency can not be built
Date: Fri, 09 Sep 2022 00:23:21 +0000
Message-ID: <130804.c1241361630@nixpkgs.nixlore.dev>
In-Reply-To: <130804@nixpkgs.nixlore.dev>
References: <130804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130804#issuecomment-1241361630
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I found the reason

```
nix-repl> nixosConfigurations.whiterun.config.environment.etc."cni/net.d"    
{ enable = true; gid = 0; group = "+0"; mode = "symlink"; source = «derivation /nix/store/rh78kizvjqingwvv4zl52p2hdkvi4c87-kubernetes-cni-config.drv»; target = "cni/net.d"; text = null; uid = 0; user = "+0"; }

nix-repl> nixosConfigurations.whiterun.config.environment.etc."cni/net.d/87-podman-bridge.conflist"
{ enable = true; gid = 0; group = "+0"; mode = "symlink"; source = «derivation /nix/store/9x6nhh29z082mg5zw1lxcnxi85kkbzag-87-podman-bridge.conflist.drv»; target = "cni/net.d/87-podman-bridge.conflist"; text = null; uid = 0; user = "+0"; }
```

The first one creates a link to a folder and the second, by consequence, tries to write to where that link points to.

The right behaviour I think it's to create one symlink for each file instead of folders too.

Edit1: my temporary workaround https://github.com/lucasew/nixcfg/blob/dac9d033464a65b47c94c896dcca08485a9a2802/nodes/whiterun/kubernetz.nix#L8
