From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kata-containers: init at 1.11.2
Date: Wed, 05 Aug 2020 05:59:55 +0000
Message-ID: <93526.rc465491384@nixpkgs.nixlore.dev>
In-Reply-To: <93526.patch.3447d8ce1a3f@nixpkgs.nixlore.dev>
References: <93526@nixpkgs.nixlore.dev> <93526.patch.3447d8ce1a3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93526#discussion_r465491384
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/kata-containers/default.nix b/pkgs/applications/virtualization/kata-containers/default.nix
> @@ -0,0 +1,196 @@
> [...]
> +      "PROXYPATH=${proxy}/libexec/kata-containers/kata-proxy"
> +      "QEMUBINDIR=${qemu}/bin"
> +      "INITRDPATH=${images}/share/kata-containers/kata-containers-initrd.img"
> +      "KERNELDIR=${images}/share/kata-containers"
> +    ];
> +  });
> +
> +in {

I would make this entire file a scope with a custom `callPackage` to better facilitate overrides.

If you're unsure how to do this here is an example: https://github.com/NixOS/nixpkgs/pull/82651/files#diff-a973f074566d70690afdc544e72c14a2.
