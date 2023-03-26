From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: enable multiple proxyCachePath support
Date: Sun, 26 Mar 2023 14:58:40 +0000
Message-ID: <223085.rc1148574001@nixpkgs.nixlore.dev>
In-Reply-To: <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
References: <223085@nixpkgs.nixlore.dev> <223085.patch.8a289bcc7995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223085#discussion_r1148574001
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -797,7 +797,7 @@ in
>        };
>  
>        proxyCache = mkOption {
> -        type = types.submodule {
> +        type = types.attrsOf (types.submodule ({ ... }: {

This is a breaking change, right? You need to provide some warning / breaking change notice in release notes and in the module itself, when did we introduce `proxyCache`? Do we have a NixOS release with it?
I would argue you should keep `proxyCache` as is and introduce `proxyCaches` for multiple proxy caches.
Deprecate `proxyCache` then remove it in the next release.
