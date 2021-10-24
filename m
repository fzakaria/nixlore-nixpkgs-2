From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Sun, 24 Oct 2021 12:58:34 +0000
Message-ID: <142706.rc735115490@nixpkgs.nixlore.dev>
In-Reply-To: <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev> <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#discussion_r735115490
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s-docker.nix b/nixos/tests/k3s-docker.nix
> @@ -0,0 +1,80 @@
> [...]
> +      machine.succeed(
> +          "zcat ${pauseImage} | docker load"
> +      )
> +
> +      machine.succeed("k3s kubectl apply -f ${testPodYaml}")
> +      machine.succeed("k3s kubectl wait --for 'condition=Ready' pod/test")
> +      machine.succeed("k3s kubectl delete -f ${testPodYaml}")
> +

A test accessing the network and exposing a network service would also be valuable.
