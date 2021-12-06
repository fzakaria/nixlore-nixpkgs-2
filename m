From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] memtest86-efi: 8.4 -> 9.3.1000
Date: Mon, 06 Dec 2021 04:27:36 +0000
Message-ID: <147574.rc762694595@nixpkgs.nixlore.dev>
In-Reply-To: <147574.rc757760362@nixpkgs.nixlore.dev>
References: <147574@nixpkgs.nixlore.dev> <147574.rc757760362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147574#discussion_r762694595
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

> I don't understand the objection, though, since it can always be changed the to use something like the Internet Archive or GitHub on the next release if convenient.

My main objections are:

1. If we will eventually revert this PR in a future release, then we should just go to using the alternative right now.  We shouldn't knowingly merge in something that will create more work in the future to revert.
2. Unless it is documented well, moving to IPFS will discourage some people from updating the derivation, since it will seem like you _have_ to use IPFS to do the update.  I imagine not all Nixpkgs maintainers are using IPFS.
3. If it is documented well, it will make updating this derivation more complicated.  I think this is an unnecessary complication to some extent, because there are easier alternatives I've listed in https://github.com/NixOS/nixpkgs/pull/147574#discussion_r758010020.

> I also don't understand why IPFS is not acceptable but the Internet Archive and GitHub are.

My own thoughts and a summary of the discourse thread:

1. If you're a programmer, I'm sure you can appreciate that people hate when new tools are forced into their workflow.  Moving ahead with using IPFS will mean that people need to use IPFS for updating this derivation.  I imagine there are many Nixpkgs maintainers that don't know IPFS (myself included).  I don't think it is surprising you would get push-back from people who don't want new tools introduced into an existing workflow.  (You can of course make the argument that it is fine to go back to not using IPFS in a future update, but if that is the case, then we should do that now and not use IPFS in the first place.)
2. There is some worry about trust.  GitHub is a big organization and already widely used and trusted in Nixpkgs.  IPFS isn't already widely used and trusted in Nixpkgs.  There is also a worry about trusting that people will keep this derivation pinned.
