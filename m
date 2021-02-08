From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Mon, 08 Feb 2021 06:41:59 +0000
Message-ID: <105026.rc571810401@nixpkgs.nixlore.dev>
In-Reply-To: <105026.patch.fe0d5a54c1d2@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev> <105026.patch.fe0d5a54c1d2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r571810401
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix b/pkgs/os-specific/darwin/apple-sdk-11.0/libSystem.nix
> @@ -0,0 +1,78 @@
> [...]
> +    "CommonCrypto" "_types" "architecture" "arpa" "atm" "bank" "bsd" "bsm"
> +    "corecrypto" "corpses" "default_pager" "device" "dispatch" "hfs" "i386"
> +    "iokit" "kern" "libkern" "mach" "mach-o" "mach_debug" "machine" "malloc"
> +    "miscfs" "net" "netinet" "netinet6" "netkey" "nfs" "os" "osfmk" "pexpert"
> +    "platform" "protocols" "pthread" "rpc" "rpcsvc" "secure" "security"
> +    "servers" "sys" "uuid" "vfs" "voucher" "xlocale"
> +  ] ++ [
> +    "arm" "xpc"

We need `arm64` here too, otherwise `Hypervisor.framework` consumers (like qemu with [this patchset](https://patchew.org/QEMU/20210120224444.71840-1-agraf@csgraf.de/)) don't have the headers they need.
