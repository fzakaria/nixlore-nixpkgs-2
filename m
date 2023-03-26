From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] podman-desktop: init at 0.12.0
Date: Sun, 26 Mar 2023 22:07:31 +0000
Message-ID: <222727.rc1148656505@nixpkgs.nixlore.dev>
In-Reply-To: <222727.patch.55024cd307e4@nixpkgs.nixlore.dev>
References: <222727@nixpkgs.nixlore.dev> <222727.patch.55024cd307e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222727#discussion_r1148656505
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/podman-desktop/default.nix b/pkgs/applications/virtualization/podman-desktop/default.nix
> @@ -0,0 +1,119 @@
> [...]
> +    runHook postBuild
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p "$out/opt/podman-desktop"
> +    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/opt/podman-desktop"

```suggestion
    mkdir -p "$out/share/lib/podman-desktop"
    cp -r dist/*-unpacked/{locales,resources{,.pak}} "$out/share/lib/podman-desktop"
```
we usually use something like that
