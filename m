From: "happyearthbytes" <happyearthbytes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kubernetes + podman/cri-o: dependency can not be built
Date: Sun, 14 Jul 2024 18:21:06 +0000
Message-ID: <130804.c2227441079@nixpkgs.nixlore.dev>
In-Reply-To: <130804@nixpkgs.nixlore.dev>
References: <130804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130804#issuecomment-2227441079
X-GitHub-Login: happyearthbytes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue is with services.kubernetes: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/cluster/kubernetes/kubelet.nix#L285

`environment.etc."cni/net.d".source = cniConfig;`

This sets the entire cni/net.d directory such that no other modules are able to add a file into `environment.etc."cni/net.d"`
