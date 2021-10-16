From: "inkpot-monkey" <inkpot-monkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Sat, 16 Oct 2021 17:21:10 +0000
Message-ID: <140994.rc730289691@nixpkgs.nixlore.dev>
In-Reply-To: <140994.rc729922877@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.rc729922877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r730289691
X-GitHub-Login: inkpot-monkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/iptables.nix b/nixos/tests/iptables.nix
> @@ -0,0 +1,14 @@
> +import ./make-test-python.nix ({ pkgs, ... }:
> +let
> +  inherit (pkgs) iptables python310;
> +in
> +{
> +  name = "iptables";
> +
> +  machine = { ... }: { };

Unfortunately not the python test script requires it to run
```
nixos-test-driver-iptables> /nix/store/9b2ljynv8yw8jy8ryj9hppnhg4spxdj0-nixos-test-driver-iptables/test-script:1:1 undefined name 'machine'
nixos-test-driver-iptables> /nix/store/9b2ljynv8yw8jy8ryj9hppnhg4spxdj0-nixos-test-driver-iptables/test-script:2:1 undefined name 'machine'
error: builder for '/nix/store/6qym5ik48bhynf2ccsd3gr5n2yvys6p6-nixos-test-driver-iptables.drv' failed with exit code 1;
