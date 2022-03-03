From: "malte-v" <malte-v@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-11-12
Date: Thu, 03 Mar 2022 16:38:56 +0000
Message-ID: <162522.rc818842024@nixpkgs.nixlore.dev>
In-Reply-To: <162522.rc818243355@nixpkgs.nixlore.dev>
References: <162522@nixpkgs.nixlore.dev> <162522.rc818243355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162522#discussion_r818842024
X-GitHub-Login: malte-v
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kakoune-cr/default.nix b/pkgs/tools/misc/kakoune-cr/default.nix
> @@ -0,0 +1,49 @@
> [...]
> +  postInstall = ''
> +    install -Dm555 share/kcr/commands/*/kcr-* -t $out/bin
> +    install -Dm444 share/kcr/applications/kcr.desktop -t $out/share/applications
> +    install -Dm444 ${icon} $out/share/icons/hicolor/scalable/apps/kcr.svg
> +    cp -r share/kcr $out/share/
> +  '';
> +
> +  doInstallCheck = false;

The default `installCheckPhase` just calls all binaries with `--help`. Most of the binaries in this package don't recognize this flag, so I disabled it initially. I've changed this to calling `--help` on `bin/kcr`, which recognizes the flag.
