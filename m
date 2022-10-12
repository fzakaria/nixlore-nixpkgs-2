From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Wed, 12 Oct 2022 08:37:42 +0000
Message-ID: <193920.rc993160265@nixpkgs.nixlore.dev>
In-Reply-To: <193920.patch.5a982f0a8cfa@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.patch.5a982f0a8cfa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r993160265
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,88 @@
> [...]
> +      wayland
> +    ]);
> +  in ''
> +    runHook preInstall
> +    mkdir -p $out/{bin,lib/hmcl-bin}
> +    cp $src $out/lib/hmcl-bin/hmcl-bin.jar
> +    install -Dm644 $icon $out/share/icons/hicolor/48x48/apps/hmcl.png
> +    makeWrapper  ${jdk}/bin/java $out/bin/hmcl-bin \

Did not test, since you also added wrapGAppsHook, will this result in double wrapping? Can we just pass gappsWrapperArgs here and `dontWrapGApps = true;`?
