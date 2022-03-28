From: "andrevmatos" <andrevmatos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] `linux_zen` & `linux_lqx`: unify, add `updateScript` & `linux_lqx` -> 5.18.7
Date: Mon, 28 Mar 2022 18:17:41 +0000
Message-ID: <161773.rc836718084@nixpkgs.nixlore.dev>
In-Reply-To: <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
References: <161773@nixpkgs.nixlore.dev> <161773.patch.9da7308bb7e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161773#discussion_r836718084
X-GitHub-Login: andrevmatos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/zen-kernels.nix b/pkgs/os-specific/linux/kernel/zen-kernels.nix
> @@ -1,16 +1,19 @@
> [...]
>  let
> +  # comments with variant added for update script
> +  # ./update-zen.py zen
>    zenVariant = {
> -    version = "5.17";
> -    suffix = "zen1";
> -    sha256 = "sha256-8DCcO2oPnwXjjm3PW7vNZKbB3S7XsEB/svAMhbPRJIo=";
> +    version = "5.17"; #zen

This won't work in `modDirVersion` for `.0` patch versions. On these, zen tag/version is e.g. `5.17-zen1` (version will be detected as `5.17`), but [`actualModDirVersion` here](https://github.com/NixOS/nixpkgs/blob/80d8655c15055472f0118a877351085cc22c1e92/pkgs/os-specific/linux/kernel/manual-config.nix#L174-L177) will expect `5.17.0` and will error. That's why I have set version as the full `5.17.0-zen1` on the last update and special-cased `rev` to be the `v5.17-zen1` tag on this case.
