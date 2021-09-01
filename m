From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: init at 0.0.10
Date: Wed, 01 Sep 2021 08:21:14 +0000
Message-ID: <136326.rc699991023@nixpkgs.nixlore.dev>
In-Reply-To: <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
References: <136326@nixpkgs.nixlore.dev> <136326.patch.dead56b7f1d9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136326#discussion_r699991023
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  # Darktile does not have an 'install' Makefile target,
> +  # so the installation is done in postBuild.
> +  postBuild = ''
> +    mkdir -p $out/bin
> +    mv darktile $out/bin
> +  '';
> +  dontInstall = true;

```suggestion
  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin
    mv darktile $out/bin

    runHook postInstall
  '';
```
