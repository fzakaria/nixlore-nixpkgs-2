From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: 8.4 -> 9.3.1000
Date: Tue, 07 Dec 2021 04:23:01 +0000
Message-ID: <147574.rc763617424@nixpkgs.nixlore.dev>
In-Reply-To: <147574.rc757760362@nixpkgs.nixlore.dev>
References: <147574@nixpkgs.nixlore.dev> <147574.rc757760362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147574#discussion_r763617424
X-GitHub-Login: TredwellGit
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
> +    # We're using IPFS because the company developing MemTest86 has stopped providing a versioned download link for the latest version:
> +    # https://forums.passmark.com/memtest86/44494-version-8-1-distribution-file-is-not-versioned
> +    urls = map (gateway: "https://bafybeigiaclhbkxljm2xiob4cgc6utcwkf6pluyc3k4p5eubmqoy2yvg5i.ipfs.${gateway}/memtest86-usb.zip") [ "cf-ipfs.com" "dweb.link" "infura-ipfs.io" "astyanax.io" "storry.tv" ];

I changed it to use the Internet Archive because it is more important for this to be updated, but I still think that IPFS is the better choice. Part of the motivation behind IPFS is to help avoid dependency on big organizations and to make it so that you don't need to trust file hosts.

I hope to promote better workflows than status quo and feel like this is not that that much of a complication, but so be it: `curl -Lf https://www.memtest86.com/downloads/memtest86-usb.zip | ipfs add --cid-version 1 -w --stdin-name memtest86-usb.zip`
