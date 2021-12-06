From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: 8.4 -> 9.3.1000
Date: Mon, 06 Dec 2021 00:43:56 +0000
Message-ID: <147574.rc762642687@nixpkgs.nixlore.dev>
In-Reply-To: <147574.rc757760362@nixpkgs.nixlore.dev>
References: <147574@nixpkgs.nixlore.dev> <147574.rc757760362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147574#discussion_r762642687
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
> +    # We're using IPFS because the company developing MemTest86 has stopped providing a versioned download link for the latest version:
> +    # https://forums.passmark.com/memtest86/44494-version-8-1-distribution-file-is-not-versioned
> +    urls = map (gateway: "https://bafybeigiaclhbkxljm2xiob4cgc6utcwkf6pluyc3k4p5eubmqoy2yvg5i.ipfs.${gateway}/memtest86-usb.zip") [ "cf-ipfs.com" "dweb.link" "infura-ipfs.io" "astyanax.io" "storry.tv" ];

@TredwellGit 

Okay, it seems like there isn't really anyone supporting using IPFS as a source in https://discourse.nixos.org/t/should-ipfs-be-used-as-a-source-for-fetchurl-in-nixpkgs/16312/1, and using IPFS means that I won't be able to update this in the future, so I won't merge this in as-is.

Although, if you wanted to change this PR to use one of the alternatives I listed in https://github.com/NixOS/nixpkgs/pull/147574#discussion_r757985797, I'd be happy to merge this in.

---------------------------

Also, it seemed like a lot of people thought that https://github.com/NixOS/nixpkgs/pull/147574#discussion_r758010020 would be really neat.
