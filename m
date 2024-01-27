From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sat, 27 Jan 2024 11:56:49 +0000
Message-ID: <245155.rc1468449378@nixpkgs.nixlore.dev>
In-Reply-To: <245155.rc1468440906@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.rc1468440906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1468449378
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -133,6 +133,7 @@ let
>        in
>          if x == null then "false"
>          else boolToString x;
> +    dropNullFields = filterAttrs (_: v: v != null);

> I think I'd prefer to explicitly drop dbuser/dbname if dbtype=="sqlite" and vice versa (also, an assertion should be thrown if e.g. sqlite & dbuser are set rather than silently letting this fail at runtime).

Thanks for the feedback :) How should this work exactly? Does one have to explicitly set dbuser/dbname to `null` if dbtype=="sqlite"?
