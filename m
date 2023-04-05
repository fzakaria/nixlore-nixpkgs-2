From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] deepin(core part2): init at 20.8
Date: Wed, 05 Apr 2023 23:05:49 +0000
Message-ID: <224016.rc1159109714@nixpkgs.nixlore.dev>
In-Reply-To: <224016.patch.b48842d5071e@nixpkgs.nixlore.dev>
References: <224016@nixpkgs.nixlore.dev> <224016.patch.b48842d5071e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224016#discussion_r1159109714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/core/dde-app-services/default.nix b/pkgs/desktops/deepin/core/dde-app-services/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  cmakeFlags = [
> +    "-DDVERSION=${version}"
> +    "-DDSG_DATA_DIR=/run/current-system/sw/share/dsg"
> +  ];
> +
> +  # qt5integration must be placed before qtsvg in QT_PLUGIN_PATH
> +  qtWrapperArgs = [
> +    "--prefix QT_PLUGIN_PATH : ${qt5integration}/${qtbase.qtPluginPrefix}"

Maybe this should be part of a deepin hook? Not sure.
