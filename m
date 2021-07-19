From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.xmm7360-pci: init at unstable-2021-05-18
Date: Mon, 19 Jul 2021 11:37:28 +0000
Message-ID: <130629.rc672220573@nixpkgs.nixlore.dev>
In-Reply-To: <130629.patch.5f96461c785b@nixpkgs.nixlore.dev>
References: <130629@nixpkgs.nixlore.dev> <130629.patch.5f96461c785b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130629#discussion_r672220573
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/xmm7360-pci/default.nix b/pkgs/os-specific/linux/xmm7360-pci/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      url = "https://github.com/xmm7360/xmm7360-pci/pull/117/commits/1379b07afb093d56ec63ae9d8d6f02876e0bcd81.patch";
> +      sha256 = "1mcdbbckda0s402s7m33mp240gi7899jca0rl7kinwryaj7pk85r";
> +    })
> +  ];
> +
> +  makeFlags = [ "KDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
> +
> +  nativeBuildInputs = [ perl bc ] ++ kernel.moduleBuildDependencies;

I'm not convinced that perl and bc are required for this build.
