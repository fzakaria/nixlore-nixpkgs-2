From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] mepo: 0.4.2 -> 0.5
Date: Sun, 04 Sep 2022 16:24:17 +0000
Message-ID: <189344.rc962339076@nixpkgs.nixlore.dev>
In-Reply-To: <189344.patch.926f3e6429a7@nixpkgs.nixlore.dev>
References: <189344@nixpkgs.nixlore.dev> <189344.patch.926f3e6429a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189344#discussion_r962339076
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/mepo/default.nix b/pkgs/applications/misc/mepo/default.nix
> @@ -16,26 +16,53 @@
> [...]
> +    substituteInPlace \
> +      scripts/mepo_ui_menu_user_pin_updater.sh \
> +      --replace gpspipe ${gpsd}/bin/gpspipe
> +  '' + lib.optionalString geoclueSupport ''
> +    substituteInPlace \
> +      scripts/mepo_ui_menu_user_pin_updater.sh \
> +      --replace /usr/libexec/geoclue-2.0/demos/ \
> +                ${geoclue2}/libexec/geoclue-2.0/demos/

```suggestion
    substituteInPlace scripts/mepo_ui_menu_user_pin_updater.sh \
      --replace /usr/libexec/geoclue-2.0/demos/ ${geoclue2}/libexec/geoclue-2.0/demos/
```
