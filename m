From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haunt: fix Guile load paths
Date: Sat, 01 May 2021 01:03:05 +0000
Message-ID: <121341.rc624340246@nixpkgs.nixlore.dev>
In-Reply-To: <121341.patch.a5c7cd577995@nixpkgs.nixlore.dev>
References: <121341@nixpkgs.nixlore.dev> <121341.patch.a5c7cd577995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121341#discussion_r624340246
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/haunt/default.nix b/pkgs/applications/misc/haunt/default.nix
> @@ -27,10 +27,22 @@ stdenv.mkDerivation rec {
> [...]
> -    wrapProgram $out/bin/haunt \
> -      --prefix GUILE_LOAD_PATH : "$out/share/guile/site:${guile-commonmark}/share/guile/site:${guile-reader}/share/guile/site" \
> -      --prefix GUILE_LOAD_COMPILED_PATH : "$out/share/guile/site:${guile-commonmark}/share/guile/site:${guile-reader}/share/guile/site"
> +  doCheck = true;
> +
> +  postInstall =
> +    let guileVersion = lib.versions.majorMinor guile.version;
> +    in

```suggestion
    let 
      guileVersion = lib.versions.majorMinor guile.version;
    in
```
