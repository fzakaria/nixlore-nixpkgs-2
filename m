From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashlink: add haxelib library to output
Date: Wed, 27 Sep 2023 12:53:25 +0000
Message-ID: <257628.rc1338562601@nixpkgs.nixlore.dev>
In-Reply-To: <257628.patch.53405816371a@nixpkgs.nixlore.dev>
References: <257628@nixpkgs.nixlore.dev> <257628.patch.53405816371a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257628#discussion_r1338562601
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/hashlink/default.nix b/pkgs/development/interpreters/hashlink/default.nix
> @@ -44,6 +44,17 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ getconf ];
>  
> +  # append default installPhase with library install for haxe
> +  postInstall = let
> +    haxelibPath =
> +      "$out/lib/haxe/${pname}/${lib.replaceStrings [ "." ] [ "," ] version}";

```suggestion
      "$out/lib/haxe/hashlink/${lib.replaceStrings [ "." ] [ "," ] version}";
```
