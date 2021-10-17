From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Sun, 17 Oct 2021 19:55:51 +0000
Message-ID: <141980.rc730467740@nixpkgs.nixlore.dev>
In-Reply-To: <141980.patch.7d89b9435a16@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev> <141980.patch.7d89b9435a16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#discussion_r730467740
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/systemd/musl.diff b/pkgs/os-specific/linux/systemd/musl.diff
> @@ -0,0 +1,26 @@
> [...]
> ++++ b/src/basic/linux/if.h
> +@@ -132,9 +132,6 @@ enum net_device_flags {
> + #define IFF_ECHO			IFF_ECHO
> + #endif /* __UAPI_DEF_IF_NET_DEVICE_FLAGS_LOWER_UP_DORMANT_ECHO */
> + 
> +-#define IFF_VOLATILE	(IFF_LOOPBACK|IFF_POINTOPOINT|IFF_BROADCAST|IFF_ECHO|\
> +-		IFF_MASTER|IFF_SLAVE|IFF_RUNNING|IFF_LOWER_UP|IFF_DORMANT)
> +-

I think I'd rather live with the warning than patch this.  The warning is benign (it's redefined, but to the same value), and it will mean less work when upgrading, and makes a small reduction to the amount of scary patching we're doing.  What do you think?
