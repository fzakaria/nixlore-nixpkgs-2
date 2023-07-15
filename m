From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.trelay: init at 22.03.5
Date: Sat, 15 Jul 2023 16:21:50 +0000
Message-ID: <243673.rc1264491635@nixpkgs.nixlore.dev>
In-Reply-To: <243673.patch.7dfa62737b3f@nixpkgs.nixlore.dev>
References: <243673@nixpkgs.nixlore.dev> <243673.patch.7dfa62737b3f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243673#discussion_r1264491635
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/trelay/default.nix b/pkgs/os-specific/linux/trelay/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  makeFlags = [
> +    "KERNELRELEASE=${kernel.modDirVersion}"
> +    "KERNEL_DIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
> +    "INSTALL_MOD_PATH=$(out)"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Trelay relays IP packets between two devices to build a IP bridge between them.";

description is not supposed to start with (or mention) the package name, and should not contain punctuation ([CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes))
