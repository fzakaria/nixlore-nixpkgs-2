From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfsprogs: 6.4.0 -> 6.6.0
Date: Thu, 14 Dec 2023 15:34:27 +0000
Message-ID: <260867.rc1426884999@nixpkgs.nixlore.dev>
In-Reply-To: <260867.rc1426003979@nixpkgs.nixlore.dev>
References: <260867@nixpkgs.nixlore.dev> <260867.rc1426003979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260867#discussion_r1426884999
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -35,6 +35,11 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
>    Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
>  
> +- `xfsprogs` was updated to version 6.5.0, which enables reverse mapping (rmapbt) and large extent counts (nrext64) by default.
> +   Support for these features was added in kernel 4.9 and 5.19 and nrext64 was deemed stable in kernel 6.5.
> +   **Current GRUB2 cannot boot from these filesystems**.

Right. So my suggestion would be to merge this as is and update this release-notes entry once (our) grub2 can read these filesystems.

But I'm obviously open to other suggestions. IMO booting from XFS is quite a niche use-case.
