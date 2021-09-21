From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: allow environment variable for /etc/ files (i.e. /etc/protocols)
Date: Tue, 21 Sep 2021 23:33:23 +0000
Message-ID: <137601.rc713488197@nixpkgs.nixlore.dev>
In-Reply-To: <137601.rc713389859@nixpkgs.nixlore.dev>
References: <137601@nixpkgs.nixlore.dev> <137601.rc713389859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137601#discussion_r713488197
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/packages/etc-files.section.md b/doc/builders/packages/etc-files.section.md
> @@ -0,0 +1,17 @@
> [...]
> +❯ nix-shell -p iana-etc
> +
> +[nix-shell:~]$ env | grep NIX_ETC
> +NIX_ETC_SERVICES=/nix/store/aj866hr8fad8flnggwdhrldm0g799ccz-iana-etc-20210225/etc/services
> +NIX_ETC_PROTOCOLS=/nix/store/aj866hr8fad8flnggwdhrldm0g799ccz-iana-etc-20210225/etc/protocols
> +```
> +
> +Nixpkg's version of [glibc](https://hydra.nixos.org/job/nixos/trunk-combined/nixpkgs.glibc.x86_64-linux) has been patched to check for the existence of these environment variables. If the environment variable are *not set*, then it will attempt to find the files at the default location within _/etc_.

How do we link to packages instead?
