From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Wed, 27 Jan 2021 05:42:10 +0000
Message-ID: <110398.rc565041998@nixpkgs.nixlore.dev>
In-Reply-To: <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev> <110398.patch.91e408f47f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#discussion_r565041998
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scenebuilder/default.nix b/pkgs/development/tools/scenebuilder/default.nix
> @@ -0,0 +1,111 @@
> [...]
> +  desktopItems = [ desktopItem ];
> +
> +  meta = with lib; {
> +    description = "A visual, drag'n'drop, layout tool for designing JavaFX application user interfaces.";
> +    homepage = "https://gluonhq.com/products/scene-builder/";
> +    license = licenses.bsd3;
> +    maintainers = with maintainers; [ wirew0rm ];
> +  };

`meta.platforms` attribute should be addressed.
```suggestion
    platforms = platforms.all;
  };
```
> [`meta.platforms` is the] list of Nix platform types on which the package is supported. Hydra builds packages according to the platform specified. If no platform is specified, the package does not have prebuilt binaries.

https://nixos.org/manual/nixpkgs/stable/#chap-meta

As a source-build package, `lib.platforms.all` should be fine, unless it were known to break on certain platforms.
