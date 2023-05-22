From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgsCross.emscripten, replacing hand-crafted emscriptenPackages
Date: Mon, 22 May 2023 18:25:06 +0000
Message-ID: <217428.rc1200878900@nixpkgs.nixlore.dev>
In-Reply-To: <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
References: <217428@nixpkgs.nixlore.dev> <217428.patch.de01f1579dee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217428#discussion_r1200878900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/emscripten/cache.nix b/pkgs/development/compilers/emscripten/cache.nix
> @@ -0,0 +1,64 @@
> [...]
> +let
> +
> +names = lib.concatStringsSep "-" emscriptenCachePackages;
> +
> +asLibrary = emscriptenStdenv:
> +  assert emscriptenStdenv.hostPlatform.isEmscripten;
> +  emscriptenStdenv.mkDerivation {
> +    pname = "${if names == "" then "unknown" else names}";

```suggestion
    pname = if names == "" then "unknown" else names;
```
