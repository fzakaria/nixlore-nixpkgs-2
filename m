From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Sun, 27 Jun 2021 10:43:14 +0000
Message-ID: <128134.rc659300917@nixpkgs.nixlore.dev>
In-Reply-To: <128134.patch.c62f91150797@nixpkgs.nixlore.dev>
References: <128134@nixpkgs.nixlore.dev> <128134.patch.c62f91150797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128134#discussion_r659300917
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21074,76 +20649,87 @@ in
> [...]
> -      };
> -      kernelPatches = kernel.kernelPatches ++ [
> -        kernelPatches.hardened.${kernel.meta.branch}
> -      ];
> -      modDirVersionArg = kernel.modDirVersion + (kernelPatches.hardened.${kernel.meta.branch}).extra;
> -      isHardened = true;
> -  });
> +  # Versioned aliases kept for backwards compatibility ------

Shouldn't these be in aliases.nix?
