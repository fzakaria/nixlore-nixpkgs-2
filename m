From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_zen: 5.13.9-zen1 -> 5.13.10-zen1
Date: Sun, 22 Aug 2021 05:45:45 +0000
Message-ID: <134708.rc693446022@nixpkgs.nixlore.dev>
In-Reply-To: <134708.rc693339610@nixpkgs.nixlore.dev>
References: <134708@nixpkgs.nixlore.dev> <134708.rc693339610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134708#discussion_r693446022
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-zen.nix b/pkgs/os-specific/linux/kernel/linux-zen.nix
> @@ -1,28 +1,33 @@
> [...]
> +  # having the full version string here makes it easier to update
> +  modDirVersion = "5.13.10-zen1";
> +  parts = lib.splitString "-" modDirVersion;
> +  version = lib.elemAt parts 0;
> +  suffix = lib.elemAt parts 1;
> +
> +  numbers = lib.splitString "." version;
> +  branch = "${lib.elemAt numbers 0}.${lib.elemAt numbers 1}";

Auto-update for linux kernels is done with an updater script. I haven't gotten around to making it include the zen kernels though.

Complexity for update purposes should go there IMO.
