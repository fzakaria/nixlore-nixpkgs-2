From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lagrange: init at 1.0.3
Date: Thu, 14 Jan 2021 06:49:33 +0000
Message-ID: <109307.rc557075649@nixpkgs.nixlore.dev>
In-Reply-To: <109307.patch.7115ea2c5236@nixpkgs.nixlore.dev>
References: <109307@nixpkgs.nixlore.dev> <109307.patch.7115ea2c5236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109307#discussion_r557075649
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/lagrange/default.nix b/pkgs/applications/networking/browsers/lagrange/default.nix
> @@ -0,0 +1,44 @@
> [...]
> +    ++ lib.optional stdenv.isDarwin AppKit;
> +
> +  hardeningDisable = lib.optional (!stdenv.cc.isClang) "format";
> +
> +  installPhase = if stdenv.isDarwin then ''
> +    mkdir -p $out/Applications
> +    mv Lagrange.app $out/Applications
> +  '' else null;

```suggestion
  installPhase = lib.optionalString stdenv.isDarwin ''
    mkdir -p $out/Applications
    mv Lagrange.app $out/Applications
  '';
```
