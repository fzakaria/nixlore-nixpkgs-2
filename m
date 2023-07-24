From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/hedgedoc: refactor to reduce option count
Date: Mon, 24 Jul 2023 19:44:16 +0000
Message-ID: <244941.rc1272679856@nixpkgs.nixlore.dev>
In-Reply-To: <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
References: <244941@nixpkgs.nixlore.dev> <244941.patch.abe468822f04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244941#discussion_r1272679856
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/hedgedoc.nix b/nixos/modules/services/web-apps/hedgedoc.nix
> @@ -1,1001 +1,254 @@
> [...]
> +      [ "services" "hedgedoc" "groups" ] [ "users" "users" name "extraGroups" ])
> +    (mkRemovedOptionModule [ "services" "hedgedoc" "workDir" ] ''
> +      This option has been removed in favor of systemd managing the state directory.
> +
> +      If you have set this option without specifying `services.settings.uploadsDir`,
> +      please move these files to `/var/lib/${name}/uploads`, or set the option to point
> +      at the correct location.
> +    '')

```suggestion
    (mkRenamedOptionModule [ "services" "hedgedoc" "configuration" ] [ "services" "hedgedoc" "settings" ])
    (mkRenamedOptionModule [ "services" "hedgedoc" "groups" ] [ "users" "users" name "extraGroups" ])
    (mkRemovedOptionModule [ "services" "hedgedoc" "workDir" ] ''
      This option has been removed in favor of systemd managing the state directory.

      If you have set this option without specifying `services.settings.uploadsDir`,
      please move these files to `/var/lib/${name}/uploads`, or set the option to point
      at the correct location.
    '')
```
