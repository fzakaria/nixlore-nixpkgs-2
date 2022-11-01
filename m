From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib.modules.doRename: Don't define warning, even as undefined, if not warning.
Date: Tue, 01 Nov 2022 19:12:50 +0000
Message-ID: <198450.rc1010806409@nixpkgs.nixlore.dev>
In-Reply-To: <198450.rc1010772822@nixpkgs.nixlore.dev>
References: <198450@nixpkgs.nixlore.dev> <198450.rc1010772822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198450#discussion_r1010806409
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/modules.nix b/lib/modules.nix
> @@ -1135,10 +1135,10 @@ rec {
>          type = toType;
>        });
>        config = mkMerge [
> -        {
> -          warnings = optional (warn && fromOpt.isDefined)
> +        (optionalAttrs warn {
> +          warnings = optional fromOpt.isDefined

Done
