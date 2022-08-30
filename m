From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmcbeans: init at 1.4.0
Date: Tue, 30 Aug 2022 19:44:29 +0000
Message-ID: <188890.rc958865525@nixpkgs.nixlore.dev>
In-Reply-To: <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
References: <188890@nixpkgs.nixlore.dev> <188890.patch.3196a6d37e74@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188890#discussion_r958865525
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/tmcbeans/default.nix b/pkgs/applications/editors/tmcbeans/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +
> +    # Create desktop item, so we can pick it from the KDE/GNOME menu
> +    mkdir -pv $out/share/applications
> +    ln -s ${desktopItem}/share/applications/* $out/share/applications
> +  '';
> +
> +  nativeBuildInputs = [ makeWrapper unzip ];
> +  buildInputs = [ perl libicns imagemagick ];

Doesn't seem to be used anywhere.
```suggestion
  buildInputs = [ libicns imagemagick ];
```
