From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/tests/k3s: add a single-node docker test, tweak the existing test
Date: Sun, 24 Oct 2021 12:54:46 +0000
Message-ID: <142706.rc735115078@nixpkgs.nixlore.dev>
In-Reply-To: <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
References: <142706@nixpkgs.nixlore.dev> <142706.patch.3c61779d5c15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142706#discussion_r735115078
X-GitHub-Login: roberth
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

```suggestion
      virtualisation.memorySize = 1536;
      virtualisation.diskSize = 4096;
```

I don't see a reason or even a way to override this, so it doesn't have to be a low priority definition.
