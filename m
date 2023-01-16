From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 21:10:35 +0000
Message-ID: <206995.rc1071580662@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071210726@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071210726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071580662
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11419,18 +11419,29 @@ self: super: with self; {
> [...]
> +  torchWithRocm = self.torch.override {
> +    magma = pkgs.magma-hip;
> +    rocmSupport = true;
> +  };
> +
> +  torchWithoutRocm = self.torch.override {
> +    rocmSupport = false;
> +  };

Hydra limits outputs to 2GB right now, does it not fit into that?
