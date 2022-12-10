From: "pbar1" <pbar1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sapling: a few tweaks
Date: Sat, 10 Dec 2022 03:30:04 +0000
Message-ID: <205320.rc1044954748@nixpkgs.nixlore.dev>
In-Reply-To: <205320.rc1044940524@nixpkgs.nixlore.dev>
References: <205320@nixpkgs.nixlore.dev> <205320.rc1044940524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205320#discussion_r1044954748
X-GitHub-Login: pbar1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/sapling/default.nix b/pkgs/applications/version-management/sapling/default.nix
> @@ -123,6 +125,25 @@ let
> [...]
> +    # 1) This applies on all systems (so no conditional a la postFixup)
> +    # 2) This doesn't require any kind of fixup itself, so we leave it out
> +    #    of postFixup for that reason, too
> +    # 3) If asked, we optionally patch in a hardcoded path to the 'nodejs' package,
> +    #    so that 'sl web' always works
> +    # 4) 'sl web' will still work if 'nodejs' is in $PATH, just not OOTB
> +    preFixup = ''
> +      sitepackages=$out/lib/${python38Packages.python.libPrefix}/site-packages

It may be compatible with 3.11 now, seeing https://github.com/facebook/sapling/commit/81685da429b7245f939792506d2b3568db1a19fe. When I update the package version I can make these changes.
