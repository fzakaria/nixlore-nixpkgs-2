From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages_zen: 5.13.9-zen1 -> 5.13.10-zen1
Date: Sat, 21 Aug 2021 10:54:16 +0000
Message-ID: <134708.rc693339610@nixpkgs.nixlore.dev>
In-Reply-To: <134708.patch.27edf4ccb48c@nixpkgs.nixlore.dev>
References: <134708@nixpkgs.nixlore.dev> <134708.patch.27edf4ccb48c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134708#discussion_r693339610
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

I think this is extremely complex for little to no gain. I would've preferred this to happen in a separate PR that isn't time critical.
