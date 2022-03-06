From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bind: 9.16.25 -> 9.18.0
Date: Sun, 06 Mar 2022 12:34:57 +0000
Message-ID: <161427.rc820228108@nixpkgs.nixlore.dev>
In-Reply-To: <161427.rc820219500@nixpkgs.nixlore.dev>
References: <161427@nixpkgs.nixlore.dev> <161427.rc820219500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161427#discussion_r820228108
X-GitHub-Login: Luflosi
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

I think you are just a little confused because reading patches of patches is very confusing. Perhaps it would be easier to look at the full file before and after. `named_g_tlsport` isn't really "patched", it's just part of the patch. The patch itself just adds a couple lines containing `#if 0` and `#endif`. Everything else is just code from the original source above and below those two lines, which is used when applying the patch. In case the patch doesn't apply exactly, for example because the line numbers changed, the patch can still be applied this way. If I were to change `named_g_tlsport` back to `named_g_dscp` again, I'm pretty sure, the patch wouldn't apply anymore. If I'm wrong and I actually did something wrong here, please tell me again.
