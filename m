From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sapling: a few tweaks
Date: Thu, 15 Dec 2022 18:18:54 +0000
Message-ID: <205320.rc1049996479@nixpkgs.nixlore.dev>
In-Reply-To: <205320.rc1044940524@nixpkgs.nixlore.dev>
References: <205320@nixpkgs.nixlore.dev> <205320.rc1044940524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205320#discussion_r1049996479
X-GitHub-Login: thoughtpolice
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

I found this very interesting and informative guide: https://devguide.python.org/versions/

I'm guessing that Nixpkgs only supports versions that are "bugfix+" level, not security+, which seems pretty reasonable given the 4-year lifeline for each version. Either way, I don't see a reason to linger on older versions; we should be able to fix this in pretty short order I think, but I'm pretty busy this week.
