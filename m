From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bind: 9.16.25 -> 9.18.0
Date: Sun, 06 Mar 2022 12:21:18 +0000
Message-ID: <161427.rc820226260@nixpkgs.nixlore.dev>
In-Reply-To: <161427.rc820219065@nixpkgs.nixlore.dev>
References: <161427@nixpkgs.nixlore.dev> <161427.rc820219065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161427#discussion_r820226260
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/dont-keep-configure-flags.patch b/pkgs/servers/dns/bind/dont-keep-configure-flags.patch
> @@ -2,38 +2,38 @@ diff --git a/bin/named/include/named/globals.h b/bin/named/include/named/globals
> [...]
> -@@ -521,7 +521,9 @@ printversion(bool verbose) {
> +@@ -481,7 +481,9 @@ printversion(bool verbose) {
>   	}
>   
>   	printf("running on %s\n", named_os_uname());
>  +#if 0
> - 	printf("built by %s with %s\n", named_g_builder, named_g_configargs);
> + 	printf("built by %s with %s\n", PACKAGE_BUILDER, PACKAGE_CONFIGARGS);

This is a common pattern to remove code using the preprocessor. Commenting out the code or just removing it would have the same effect.
