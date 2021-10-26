From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Tue, 26 Oct 2021 00:44:11 +0000
Message-ID: <142706.rc736061537@nixpkgs.nixlore.dev>
In-Reply-To: <142706.rc735115078@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev> <142706.rc735115078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#discussion_r736061537
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/k3s-docker.nix b/nixos/tests/k3s-docker.nix
> @@ -0,0 +1,80 @@
> [...]
> +    };
> +
> +    machine = { pkgs, ... }: {
> +      environment.systemPackages = with pkgs; [ k3s gzip ];
> +
> +      # k3s uses enough resources the default vm fails.
> +      virtualisation.memorySize = pkgs.lib.mkDefault 1536;
> +      virtualisation.diskSize = pkgs.lib.mkDefault 4096;

Yup, done. Maybe it was necessary when I first wrote this test, or maybe I copied it from somewhere :man_shrugging:
