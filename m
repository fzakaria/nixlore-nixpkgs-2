From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.installApplication + unpkg + unxar: init
Date: Tue, 30 Nov 2021 18:58:36 +0000
Message-ID: <147567.rc759574475@nixpkgs.nixlore.dev>
In-Reply-To: <147567.patch.59b9a1bf9511@nixpkgs.nixlore.dev>
References: <147567@nixpkgs.nixlore.dev> <147567.patch.59b9a1bf9511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147567#discussion_r759574475
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/archivers/unxar/default.nix b/pkgs/tools/archivers/unxar/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  buildInputs = [ xar ];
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
