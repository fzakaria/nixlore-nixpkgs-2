From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Tue, 29 Jun 2021 07:28:54 +0000
Message-ID: <128134.rc660351872@nixpkgs.nixlore.dev>
In-Reply-To: <128134.rc659300917@nixpkgs.nixlore.dev>
References: <128134@nixpkgs.nixlore.dev> <128134.rc659300917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128134#discussion_r660351872
X-GitHub-Login: xaverdh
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

Yes, I moved them there. It caused some fallout, because of `allowAliases = false` in nixpkgs / with ofborg; just fixed that.
