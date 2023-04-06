From: "wineee" <wineee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepin(core part2): init at 20.8
Date: Thu, 06 Apr 2023 02:11:33 +0000
Message-ID: <224016.rc1159216346@nixpkgs.nixlore.dev>
In-Reply-To: <224016.rc1159109442@nixpkgs.nixlore.dev>
References: <224016@nixpkgs.nixlore.dev> <224016.rc1159109442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224016#discussion_r1159216346
X-GitHub-Login: wineee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-dock/default.nix b/pkgs/desktops/deepin/core/dde-dock/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +
> +  # qt5integration must be placed before qtsvg in QT_PLUGIN_PATH
> +  qtWrapperArgs = [
> +    "--prefix QT_PLUGIN_PATH : ${qt5integration}/${qtbase.qtPluginPrefix}"
> +  ];
> +
> +  preFixup = ''
> +    glib-compile-schemas ${glib.makeSchemaPath "$out" "${pname}-${version}"}

For desktop environment，we need something like：
https://github.com/NixOS/nixpkgs/blob/master/pkgs/desktops/gnome/nixos/gsettings-overrides/default.nix

glib-compile-schemas for single application maybe not necessary
