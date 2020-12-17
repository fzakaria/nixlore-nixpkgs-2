From: "archseer" <archseer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Initrd improvements
Date: Thu, 17 Dec 2020 00:39:45 +0000
Message-ID: <97145.rc544725168@nixpkgs.nixlore.dev>
In-Reply-To: <97145.patch.14fbf575ecd4@nixpkgs.nixlore.dev>
References: <97145@nixpkgs.nixlore.dev> <97145.patch.14fbf575ecd4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97145#discussion_r544725168
X-GitHub-Login: archseer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/kernel/initrd-compressor-meta.nix b/pkgs/build-support/kernel/initrd-compressor-meta.nix
> @@ -0,0 +1,52 @@
> [...]
> +  lzop = {
> +    executable = pkgs: "${pkgs.lzop}/bin/lzop";
> +    ubootName = "lzo";
> +    extension = ".lzo";
> +  };
> +  zstd = {
> +    executable = pkgs: "${pkgs.zstd}/bin/zstd";
> +    ubootName = "zstd";

Can you configure the defaultArgs to be `-10`? That's the compression value we settled on in https://github.com/NixOS/nixpkgs/pull/105777
