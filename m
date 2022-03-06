From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bind: 9.16.25 -> 9.18.0
Date: Sun, 06 Mar 2022 11:26:16 +0000
Message-ID: <161427.rc820219500@nixpkgs.nixlore.dev>
In-Reply-To: <161427.patch.44550cc85c2f@nixpkgs.nixlore.dev>
References: <161427@nixpkgs.nixlore.dev> <161427.patch.44550cc85c2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161427#discussion_r820219500
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/bind/dont-keep-configure-flags.patch b/pkgs/servers/dns/bind/dont-keep-configure-flags.patch
> @@ -2,38 +2,38 @@ diff --git a/bin/named/include/named/globals.h b/bin/named/include/named/globals
> [...]
> + EXTERN const char *named_g_configargs	INIT(PACKAGE_CONFIGARGS);
>  +#endif
> - EXTERN const char *named_g_builder	  INIT(BUILDER);
> - EXTERN in_port_t named_g_port		  INIT(0);
> - EXTERN isc_dscp_t named_g_dscp		  INIT(-1);
> + EXTERN const char *named_g_builder	INIT(PACKAGE_BUILDER);
> + EXTERN in_port_t named_g_port		INIT(0);
> + EXTERN in_port_t named_g_tlsport	INIT(0);

Looking at the original file, it [looks like](https://gitlab.isc.org/isc-projects/bind9/-/blob/51147fa567ce6cb301fad0e882f48f166bb8e2d8/bin/named/include/named/globals.h#L78) `named_g_tlsport` doesn't need to be patched, meaning that line should probably not be in the patch. Possibly others too.
