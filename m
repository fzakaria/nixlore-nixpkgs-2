From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deno: 1.15.3 -> 1.16.2
Date: Fri, 19 Nov 2021 13:47:13 +0000
Message-ID: <146543.rc753203141@nixpkgs.nixlore.dev>
In-Reply-To: <146543.patch.c5ab781203b2@nixpkgs.nixlore.dev>
References: <146543@nixpkgs.nixlore.dev> <146543.patch.c5ab781203b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146543#discussion_r753203141
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -35,20 +35,9 @@ rustPlatform.buildRustPackage rec {
> [...]
> -      }
> -
> -      # Copy over the `librusty_v8.a` file inside target/XYZ/gn_out/obj, symlink not allowed
> -      _librusty_v8_setup "debug" "release" "${arch}/release"
> -    '';
> +  # The v8 package will try to download a `librusty_v8.a` release at build time to our read-only filesystem
> +  # To avoid this we pre-download the file and export it via RUSTY_V8_ARCHIVE
> +  RUSTY_V8_ARCHIVE = "${librusty_v8}";

```suggestion
  RUSTY_V8_ARCHIVE = librusty_v8;
```
