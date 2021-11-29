From: "TredwellGit" <TredwellGit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: 8.4 -> 9.3.1000
Date: Mon, 29 Nov 2021 02:30:32 +0000
Message-ID: <147574.rc758001419@nixpkgs.nixlore.dev>
In-Reply-To: <147574.rc757760362@nixpkgs.nixlore.dev>
References: <147574@nixpkgs.nixlore.dev> <147574.rc757760362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147574#discussion_r758001419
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

>When it comes time to update to a new version, I won't be able to do it, because I don't use IPFS.

If I am unavailable to update it, then you can replace it with a file on a traditional file host or the previous version.

>From reading https://docs.ipfs.io/how-to/pin-files/, it appears that now the zip file is just hosted by you (and anyone that downloads it from you).

The file is available from anyone who has it on IPFS even if it is not hosted in the context of Nixpkgs. I am pinning it on an IPFS hosting service so that it is guaranteed to be available from at least me at all times. Someone else could be hosting this file for another purpose and we would automatically benefit.

>Switch to using some mirror from another Linux distribution.
>Just upload the zip files to a repo on GitHub and use that as the source.
>web.archive.org for these kinds of files

The way I have it hosted is at least as reliable as any of these sources and is likely more reliable because anyone who access or pins this file for any purpose is a mirror. I didn't think that this would be any more controversial than just uploading it to something like GitHub or the Internet Archive. I really prefer IPFS, however, because it is not centrally dependent on any one entity being available and is designed to host data in situations like this.
