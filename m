From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: add musl patches
Date: Sun, 17 Oct 2021 19:59:35 +0000
Message-ID: <141980.rc730468207@nixpkgs.nixlore.dev>
In-Reply-To: <141980.rc730467740@nixpkgs.nixlore.dev>
References: <141980@nixpkgs.nixlore.dev> <141980.rc730467740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141980#discussion_r730468207
X-GitHub-Login: yu-re-ka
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

I agree, but I couldn't figure out how to disable `-Werror` in the build.
