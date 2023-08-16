From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeDarwinBundle: use binary wrapper
Date: Wed, 16 Aug 2023 09:47:27 +0000
Message-ID: <249268.rc1295651841@nixpkgs.nixlore.dev>
In-Reply-To: <249268.patch.55d5ebb07a99@nixpkgs.nixlore.dev>
References: <249268@nixpkgs.nixlore.dev> <249268.patch.55d5ebb07a99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249268#discussion_r1295651841
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/remmina/default.nix b/pkgs/applications/networking/remote/remmina/default.nix
> @@ -23,7 +23,8 @@ stdenv.mkDerivation (finalAttrs: {
>      sha256 = "sha256-oEgpav4oQ9Sld9PY4TsutS5xEnhQgOHnpQhDesRFTeQ=";
>    };
>  
> -  nativeBuildInputs = [ cmake ninja pkg-config wrapGAppsHook ];

Clicking on `result/Applications/Remmina.app` in Finder doesn't do anything for me. `remmina-file-wrapper` seems to be looking for `remmina` in `$PATH` instead of the store location

```
> nix-build . -A remmina
/nix/store/vz6sx6lphzr1iklzxg4i6d89rq9f5gzn-remmina-1.4.31
> result/Applications/Remmina.app/Contents/MacOS/Remmina
/nix/store/vz6sx6lphzr1iklzxg4i6d89rq9f5gzn-remmina-1.4.31/bin/.remmina-file-wrapper-wrapped: line 52: remmina: command not found
```
