From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] rocm-related: implement more derivations
Date: Mon, 16 Jan 2023 20:53:42 +0000
Message-ID: <206995.rc1071573732@nixpkgs.nixlore.dev>
In-Reply-To: <206995.rc1071210726@nixpkgs.nixlore.dev>
References: <206995@nixpkgs.nixlore.dev> <206995.rc1071210726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206995#discussion_r1071573732
X-GitHub-Login: Madouura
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

IIRC, the hydra limit includes the sum of all outputs.
So, I can't just put say, 2 of the .so files into ``${rocfft.lib}`` and link them into ``${rocfft}``.
We would have to build twice and remove two of the .so files from one and link them in the other to work around this, if we could not just either increase the hydra limit or make a special exception for rocfft.
