From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: fix darwin build
Date: Tue, 18 May 2021 16:34:28 +0000
Message-ID: <123538.rc634567435@nixpkgs.nixlore.dev>
In-Reply-To: <123538.patch.13280a1e2448@nixpkgs.nixlore.dev>
References: <123538@nixpkgs.nixlore.dev> <123538.patch.13280a1e2448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123538#discussion_r634567435
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/texlab/default.nix b/pkgs/development/tools/misc/texlab/default.nix
> @@ -32,9 +34,9 @@ rustPlatform.buildRustPackage rec {
>      # links to the generated rlib and doesn't reference the dylib. I
>      # couldn't find any way to prevent building this by passing cargo flags.
>      # See https://gitlab.com/Kanedias/html2md/-/blob/0.2.10/Cargo.toml#L20
> -    rm "$out/lib/libhtml2md.so"
> +    rm "$out/lib/libhtml2md.${if stdenv.isDarwin then "dylib" else "so"}"

```suggestion
    rm "$out/lib/libhtml2md${stdenv.hostPlatform.extensions.sharedLibrary}"
```
