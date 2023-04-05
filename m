From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepin(core part2): init at 20.8
Date: Wed, 05 Apr 2023 23:05:12 +0000
Message-ID: <224016.rc1159109442@nixpkgs.nixlore.dev>
In-Reply-To: <224016.patch.082ee207f13c@nixpkgs.nixlore.dev>
References: <224016@nixpkgs.nixlore.dev> <224016.patch.082ee207f13c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224016#discussion_r1159109442
X-GitHub-Login: SuperSandro2000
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

Isn't this done automatically? Should we create a hook if not?
