From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nextcloud: Move database options into freeForm settings
Date: Sat, 27 Jan 2024 10:47:48 +0000
Message-ID: <245155.rc1468440906@nixpkgs.nixlore.dev>
In-Reply-To: <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
References: <245155@nixpkgs.nixlore.dev> <245155.patch.6e4546abeeaf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245155#discussion_r1468440906
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
> @@ -133,6 +133,7 @@ let
>        in
>          if x == null then "false"
>          else boolToString x;
> +    dropNullFields = filterAttrs (_: v: v != null);

This seems like a way to introduce very weird and unexpected behavior. I think it's preferable to explicitly set defaults here anyways (then these are also documented in the manual).

I think I'd prefer to explicitly drop dbuser/dbname if dbtype=="sqlite" and vice versa (also, an assertion should be thrown if e.g. sqlite & dbuser are set rather than silently letting this fail at runtime).
