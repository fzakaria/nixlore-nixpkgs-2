From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ploticus: Fix PREFAB settings, add test
Date: Sat, 18 Feb 2023 17:06:16 +0000
Message-ID: <216926.rc1111061207@nixpkgs.nixlore.dev>
In-Reply-To: <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
References: <216926@nixpkgs.nixlore.dev> <216926.patch.c7e4b3c96929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216926#discussion_r1111061207
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/ploticus/default.nix b/pkgs/tools/graphics/ploticus/default.nix
> @@ -62,6 +63,14 @@ stdenv.mkDerivation rec {
>      ln -s "pl" "$out/bin/ploticus"
>    '';
>  
> +  passthru.tests = {
> +    simple = runCommand "${pname}-test" {} ''

```suggestion
    prefab = runCommand "ploticus-prefab-test" {} ''
```
