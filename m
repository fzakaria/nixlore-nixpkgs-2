From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] memtest86-efi: 8.4 -> 9.3.1000
Date: Fri, 18 Feb 2022 01:53:57 +0000
Message-ID: <160490.rc809614319@nixpkgs.nixlore.dev>
In-Reply-To: <160490.patch.58bdabab1ad7@nixpkgs.nixlore.dev>
References: <160490@nixpkgs.nixlore.dev> <160490.patch.58bdabab1ad7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160490#discussion_r809614319
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/memtest86-efi/default.nix b/pkgs/tools/misc/memtest86-efi/default.nix
> @@ -8,23 +8,13 @@
> [...]
> -    # It does look like redistribution is okay, so if we had somewhere to host
> -    # binaries that we make sure to version, then we could probably keep up
> -    # with the latest versions released by the company.
> -    url = "https://www.memtest86.com/downloads/memtest86-${version}-usb.zip";
> -    sha256 = "sha256-jh4FKCYZbOQhRv6B7N8Hmw6RQCQvbBGaGFTMLwM1nk8=";
> +    # We're using the Internet Archive Wayback Machine because the company developing MemTest86 has stopped providing a versioned download link for the latest version:
> +    # https://forums.passmark.com/memtest86/44494-version-8-1-distribution-file-is-not-versioned
> +    url = "https://web.archive.org/web/20211111004725/https://www.memtest86.com/downloads/memtest86-usb.zip";

@aanderse Ah, sorry, I'm trying to say that since this binary is being downloaded from web.archive.org, you could potentially change the date in the URL to get an older version of the www.memtest86.com site, which would likely have `memtest86-efi-8.4` instead of 9.3.1000.

This would be a way to prevent bumping a major version on a stable branch.

-----------------------------------

Although like I said above, this would be slightly more work than just going ahead and merging this PR as-is.  I probably won't have time in the next week or two to review this, but I'm happy to hand this over to either of you, @aanderse @ajs124.  If you want to test and merge-in as-is, please feel free.  If you want to fix up the URL so that it gets the 8.4 version and test and merge-in, please feel free to do that instead.

And, of course, please feel free to add yourself as a maintainer.
