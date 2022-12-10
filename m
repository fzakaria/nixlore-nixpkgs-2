From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sapling: a few tweaks
Date: Sat, 10 Dec 2022 01:18:29 +0000
Message-ID: <205320.rc1044940524@nixpkgs.nixlore.dev>
In-Reply-To: <205320.patch.0da304bc6551@nixpkgs.nixlore.dev>
References: <205320@nixpkgs.nixlore.dev> <205320.patch.0da304bc6551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205320#discussion_r1044940524
X-GitHub-Login: SuperSandro2000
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

```suggestion
      sitepackages=$out/${python38Packages.python.sitePackages}
```

```suggestion
      sitepackages=$out/${python38.sitePackages}
``` 

Also python38 is EOL and we no longer support it.
