From: "martinetd" <martinetd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 07:34:26 +0000
Message-ID: <260006.rc1359230139@nixpkgs.nixlore.dev>
In-Reply-To: <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.patch.e6de61b2fbc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359230139
X-GitHub-Login: martinetd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> +        "proxy65"
> +      ] ++ cfg.package.communityModules
> +        ++ mapAttrsToList (k: _: k) (filterAttrs (_: v: v == true) cfg.modules);
> +
> +      modules_disabled = mapAttrsToList (k: _: k) (filterAttrs (_: v: v == false) cfg.modules);
> +
> +      disco_items =
> +        mapAttrsToList (k: v: [ k "${k} HTTP upload endpoint" ]) (filterAttrs (k: v: v.module == "http_upload") cfg.components) ++

`${k} HTTP upload endpoint` used to be `HTTP upload endpoint` -- this is probably fine as it looks like a comment to me, but didn't check.

More importantly, we now have a disco_items in base of config and one in each virtualhosts, but the content isn't repeated. My config didn't have one in the virtualhost so if the vhost inherited base config that changed:
```
-disco_items = {
-disco_items = {
-{ "tmp.xxx", "HTTP upload endpoint"};
-{ "rooms.xxx", "rooms.xxx MUC endpoint"};
-};
+disco_items = { { "tmp.xxx", "tmp.xxx HTTP upload endpoint" }, { "rooms.xxx", "rooms.xxx MUC endpoint" } }

VirtualHost "xxx"
+disco_items = {  }
```

Similarly, the vhost now has empty `modules_disabled = {}` and `modules_enabled  = {}` which might or might not matter
