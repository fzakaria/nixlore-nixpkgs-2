From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/71] Native support for Apple Silicon
Date: Thu, 26 Nov 2020 11:56:40 +0000
Message-ID: <105026.rc530978642@nixpkgs.nixlore.dev>
In-Reply-To: <105026@nixpkgs.nixlore.dev>
References: <105026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105026#discussion_r530978642
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/macosx-sdk/libSystem.nix b/pkgs/os-specific/darwin/macosx-sdk/libSystem.nix
> @@ -0,0 +1,78 @@
> [...]
> +    "corecrypto" "corpses" "default_pager" "device" "dispatch" "hfs" "i386"
> +    "iokit" "kern" "libkern" "mach" "mach-o" "mach_debug" "machine" "malloc"
> +    "miscfs" "net" "netinet" "netinet6" "netkey" "nfs" "os" "osfmk" "pexpert"
> +    "platform" "protocols" "pthread" "rpc" "rpcsvc" "secure" "security"
> +    "servers" "sys" "uuid" "vfs" "voucher" "xlocale"
> +  ] ++ [
> +    "arm" "xpc"
> +  ];

This isn't open source libSystem, but Apple SDK libSystem. In the upstream sdk all the headers are in a single directory, so I don't know which ones are part of libSystem and which are unrelated. I've approximated it by looking at the output of the current libSystem.
