From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] liana: init at 2.0
Date: Sun, 03 Sep 2023 13:45:07 +0000
Message-ID: <252917.rc1314261936@nixpkgs.nixlore.dev>
In-Reply-To: <252917.r1608529768@nixpkgs.nixlore.dev>
References: <252917@nixpkgs.nixlore.dev> <252917.r1608529768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252917#discussion_r1314261936
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/liana/default.nix b/pkgs/applications/blockchains/liana/default.nix
> @@ -0,0 +1,85 @@
> [...]
> +    systemd
> +  ];
> +
> +  sourceRoot = "source/gui";
> +
> +  postInstall = ''
> +    install -Dm0644 $src/gui/ui/static/logos/liana-app-icon.svg $out/share/icons/hicolor/scalable/apps/liana.svg
> +    wrapProgram $out/bin/liana-gui --prefix LD_LIBRARY_PATH : "${builtins.foldl' (a: b: "${a}:${b}/lib") "${pkgs.vulkan-loader}/lib" buildInputs}"

Can you make this work via `lib.makeLibraryPath` ?
