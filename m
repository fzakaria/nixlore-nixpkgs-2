From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Tue, 30 Nov 2021 19:55:39 +0000
Message-ID: <147567.rc759613419@nixpkgs.nixlore.dev>
In-Reply-To: <147567.patch.f574e3e2a81c@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev> <147567.patch.f574e3e2a81c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567#discussion_r759613419
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unpkg/default.nix b/pkgs/tools/archivers/unpkg/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nativeBuildInputs = [ xar ];
> +  setupHook = ./setup-hook.sh;
> +
> +  src = ./.;
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    ln -s $(command -v xar) $out/bin/xar

```suggestion
    ln -s ${xar}/bin/xar $out/bin/xar
```
