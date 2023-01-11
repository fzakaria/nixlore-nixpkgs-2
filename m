From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lv_img_conv: init at 0.4.0
Date: Wed, 11 Jan 2023 14:04:44 +0000
Message-ID: <204924.rc1067030998@nixpkgs.nixlore.dev>
In-Reply-To: <204924.patch.d945687cf606@nixpkgs.nixlore.dev>
References: <204924@nixpkgs.nixlore.dev> <204924.patch.d945687cf606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204924#discussion_r1067030998
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/lv_img_conv/default.nix b/pkgs/development/tools/lv_img_conv/default.nix
> @@ -0,0 +1,57 @@
> [...]
> +    cairo
> +    pango
> +    nodePackages.ts-node
> +  ];
> +
> +  postInstall = ''
> +    echo "#!/usr/bin/env sh" > "$out/bin/lv_img_conv"
> +    echo "${nodePackages.ts-node}/bin/ts-node $out/lib/node_modules/lv_img_conv/lib/cli.ts \$@" >> "$out/bin/lv_img_conv"

Please use makeWrapper
