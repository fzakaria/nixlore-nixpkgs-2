From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] move linux packages out of all-packages
Date: Tue, 18 May 2021 08:06:00 +0000
Message-ID: <123401.rc634142952@nixpkgs.nixlore.dev>
In-Reply-To: <123401.rc634105527@nixpkgs.nixlore.dev>
References: <123401@nixpkgs.nixlore.dev> <123401.rc634105527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123401#discussion_r634142952
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -20547,34 +20120,62 @@ in
> [...]
> -      kernelPatches = kernel.kernelPatches ++ [
> -        kernelPatches.hardened.${kernel.meta.branch}
> -      ];
> -      modDirVersionArg = kernel.modDirVersion + (kernelPatches.hardened.${kernel.meta.branch}).extra;
> -      isHardened = true;
> -  });
> +  # for backwards compatibility ---
> +  # TODO: deprecate these?

to clarify: the issue is that we have to merge attributes into `pkgs`, and I don't know how to do that in all-packages (in an unobtrusive way)
