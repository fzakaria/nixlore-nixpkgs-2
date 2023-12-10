From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xxd: reduce closure size by splitting it into it's own output
Date: Sun, 10 Dec 2023 19:51:09 +0000
Message-ID: <254766.rc1421806552@nixpkgs.nixlore.dev>
In-Reply-To: <254766.rc1421801835@nixpkgs.nixlore.dev>
References: <254766@nixpkgs.nixlore.dev> <254766.rc1421801835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254766#discussion_r1421806552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2405.section.md b/nixos/doc/manual/release-notes/rl-2405.section.md
> @@ -32,8 +32,7 @@ The pre-existing [services.ankisyncd](#opt-services.ankisyncd.enable) has been m
>  - `mkosi` was updated to v19. Parts of the user interface have changed. Consult the
>    [release notes](https://github.com/systemd/mkosi/releases/tag/v19) for a list of changes.
>  
> -- `services.avahi.nssmdns` got split into `services.avahi.nssmdns4` and `services.avahi.nssmdns6` which enable the mDNS NSS switch for IPv4 and IPv6 respectively.
> -  Since most mDNS responders only register IPv4 addresses, most users want to keep the IPv6 support disabled to avoid long timeouts.
> +- `xxd` has been moved from `vim` default output to its own output to reduce closure size. The canonical way to reference it across all platforms is `unixtools.xxd`.

ups, habbit since I was removing that line for a while when the patch was only part of my forked branch.
