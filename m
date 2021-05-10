From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Mon, 10 May 2021 10:09:43 +0000
Message-ID: <115011.rc629235556@nixpkgs.nixlore.dev>
In-Reply-To: <115011.rc628578385@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.rc628578385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r629235556
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  postInstall = ''
> +    install -Dm555 share/kcr/commands/*/kcr-* -t $out/bin
> +    install -Dm444 $icon $out/share/icons/hicolor/scalable/apps/${icon.name}
> +    install -Dm444 share/kcr/applications/kakoune.desktop -t $out/share/applications
> +    cp -r share/kcr $out/share/
> +  '';
> +

I added `kakoune` to `buildInputs`, that should fix it, right?
