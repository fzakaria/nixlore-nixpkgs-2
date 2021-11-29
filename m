From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: 8.4 -> 9.3.1000
Date: Mon, 29 Nov 2021 01:24:27 +0000
Message-ID: <147574.rc757985797@nixpkgs.nixlore.dev>
In-Reply-To: <147574.rc757760362@nixpkgs.nixlore.dev>
References: <147574@nixpkgs.nixlore.dev> <147574.rc757760362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147574#discussion_r757985797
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

Wow, the the IPFS documentation is sure nice.  A bunch of work must have went in to making that simple and easy-to-understand.

---------------------------------------------------

My main concerns with this are the following:

1. When it comes time to update to a new version, I won't be able to do it, because I don't use IPFS.
2. > It is more reliable than using the MemTest86 website because the file is hosted by anyone that has the file and we can use any public gateway.

    From reading https://docs.ipfs.io/how-to/pin-files/, it appears that now the zip file is just hosted by you (and anyone that downloads it from you).  It is entirely possible that you stop using IPFS/Nix and the file just vanishes from IPFS?

    It seems like downloading it from the company's website could be more future-proof.

Here's my suggestions of how we should proceed (in order of my preference):

1. Continue to just use one version behind the current version, since the company provides versioned zip files for old versions.  For instance, the current latest version is `9.3.1000`, but there is no https://www.memtest86.com/downloads/memtest86-9.3-1000-usb.zip.  However, there _is_ a zip file for the previous version available: https://www.memtest86.com/downloads/memtest86-9.2.2000-usb.zip
2. Switch to using some mirror from another Linux distribution.  I haven't checked, but I wouldn't be surprised if another Linux distribution has a mirror of files like this.
3. Just upload the zip files to a repo on GitHub and use that as the source.  The zip files are less than 10 mb, so hopefully this won't be a problem.

Just in case, I'll ask on Discourse to see how other people feel about using IPFS as a source here in Nixpkgs.
