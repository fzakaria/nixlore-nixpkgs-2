From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Sat, 05 Mar 2022 15:16:24 +0000
Message-ID: <161773.rc820114951@nixpkgs.nixlore.dev>
In-Reply-To: <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r820114951
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -0,0 +1,46 @@
> [...]
> +    isLqx = true;
> +  };
> +in
> +let
> +  fillVariant = variant@{version, suffix, ...}: variant // {
> +    modDirVersion = "${version}-${suffix}";
> +    branch = lib.versions.majorMinor version + "/master";
> +  };

We don't need this abstraction, just inline these two where they're used.
