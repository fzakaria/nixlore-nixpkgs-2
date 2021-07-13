From: "musfay" <musfay@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] layan-gtk-theme: init at 2021-06-30
Date: Tue, 13 Jul 2021 07:52:51 +0000
Message-ID: <130064.rc668516074@nixpkgs.nixlore.dev>
In-Reply-To: <130064.patch.b370ae2fe601@nixpkgs.nixlore.dev>
References: <130064@nixpkgs.nixlore.dev> <130064.patch.b370ae2fe601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130064#discussion_r668516074
X-GitHub-Login: musfay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/layan-gtk-theme/default.nix b/pkgs/data/themes/layan-gtk-theme/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    sha256 = "sha256-FI8+AJlcPHGOzxN6HUKLtPGLe8JTfTQ9Az9NsvVUK7g=";
> +  };
> +
> +  installPhase = ''
> +    patchShebangs .
> +    mkdir -p $out/share/themes
> +    ./install.sh -d $out/share/themes -n Layan
> +  '';

```suggestion
  installPhase = ''
    runHook preInstall
    patchShebangs .
    mkdir -p $out/share/themes
    ./install.sh -d $out/share/themes -n Layan
    runHook postInstall
  '';
```
