From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_lagrange:_1.5.2_=E2=86=92_1.6.2?=
Date: Fri, 30 Jul 2021 12:47:39 +0000
Message-ID: <132060.rc679898104@nixpkgs.nixlore.dev>
In-Reply-To: <132060.patch.f8634b5d9527@nixpkgs.nixlore.dev>
References: <132060@nixpkgs.nixlore.dev> <132060.patch.f8634b5d9527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132060#discussion_r679898104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/lagrange/default.nix b/pkgs/applications/networking/browsers/lagrange/default.nix
> @@ -15,23 +17,28 @@
> [...]
> +  cmakeFlags = [
> +    "-DENABLE_HARFBUZZ_MINIMAL:BOOL=OFF"
> +    "-DENABLE_FRIBIDI_BUILD:BOOL=OFF"
> +  ];
> +
>    installPhase = if stdenv.isDarwin then ''
>      mkdir -p $out/Applications
>      mv Lagrange.app $out/Applications

```suggestion
  installPhase = lib.optionalString stdenv.isDarwin ''
    mkdir -p $out/Applications
    mv Lagrange.app $out/Applications
  '';
```
