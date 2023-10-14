From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 07:37:55 +0000
Message-ID: <260006.rc1359230470@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359230470
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> 
> -      s2s_secure_domains = ${toLua cfg.s2sSecureDomains}
> -
> -      authentication = ${toLua cfg.authentication}
> -
> -      http_interfaces = ${toLua cfg.httpInterfaces}
> -
> -      https_interfaces = ${toLua cfg.httpsInterfaces}

These two seem gone from my generated config file; used to be
```
-http_interfaces = { "*", "::" }
-
-https_interfaces = { "*", "::" }
```
(I didn't set interfaces explictly, so the problem would be that while we remap them we don't preserve the default; not sure if important or if prosody default matches)
