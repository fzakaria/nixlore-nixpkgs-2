From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kresd: add RFC 42 style .settings [experimental]
Date: Thu, 24 Apr 2025 00:07:28 +0000
Message-ID: <154610.rc2057075934@nixpkgs.nixlore.dev>
In-Reply-To: <154610.patch.ae9524ebec59@nixpkgs.nixlore.dev>
References: <154610@nixpkgs.nixlore.dev> <154610.patch.ae9524ebec59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154610#discussion_r2057075934
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/kresd.nix b/nixos/modules/services/networking/kresd.nix
> @@ -2,6 +2,13 @@
>  let
>    cfg = config.services.kresd;
>  
> +  # TODO: partial override of defaults doesn't work,
> +  # but perhaps it will be OK as empty anyway?
> +  settings_default = { };

You want to move them to config or write something like the following to config.

```
config.services.knot-resolver.settings = options.services.knot-resolver.settings.default;
```
