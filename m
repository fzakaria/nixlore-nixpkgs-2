From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitsas: init at 2.3
Date: Sat, 06 Mar 2021 17:36:29 +0000
Message-ID: <115270.rc588908590@nixpkgs.nixlore.dev>
In-Reply-To: <115270.patch.8d75eaf225de@nixpkgs.nixlore.dev>
References: <115270@nixpkgs.nixlore.dev> <115270.patch.8d75eaf225de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115270#discussion_r588908590
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/kitsas/default.nix b/pkgs/applications/office/kitsas/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  # We use a separate build-dir as otherwise ld seems to get confused between
> +  # directory and executable name on buildPhase.
> +  configurePhase = ''
> +    mkdir build-linux
> +    cd build-linux
> +    qmake $src/kitsas/kitsas.pro -spec linux-g++ "CONFIG+=release" && make qmake_all
> +  '';
> +  preFixup = ''

```suggestion
  '';

  preFixup = ''
```
