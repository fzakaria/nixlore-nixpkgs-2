From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pikchr: enable tcl support (and related stuff)
Date: Thu, 19 Jan 2023 14:08:22 +0000
Message-ID: <211550.rc1081312524@nixpkgs.nixlore.dev>
In-Reply-To: <211550.patch.7f0ebaecd107@nixpkgs.nixlore.dev>
References: <211550@nixpkgs.nixlore.dev> <211550.patch.7f0ebaecd107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211550#discussion_r1081312524
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
> @@ -18,14 +19,29 @@ stdenv.mkDerivation {
> [...]
> +  buildFlags = [ "pikchr" ] ++ lib.optional (tcl != null) "piktcl";
> +
>    installPhase = ''
> +    runHook preInstall
>      install -Dm755 pikchr $out/bin/pikchr
>      install -Dm755 pikchr.out $out/lib/pikchr.o
>      install -Dm644 pikchr.h $out/include/pikchr.h
> +  '' + lib.optionalString (tcl != null) ''

```suggestion
  '' + lib.optionalString enableTcl ''
```
