From: "apfelkuchen6" <apfelkuchen6@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] texlive: split outputs & spring cleaning
Date: Tue, 29 Aug 2023 14:38:52 +0000
Message-ID: <252012.rc1308940505@nixpkgs.nixlore.dev>
In-Reply-To: <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
References: <252012@nixpkgs.nixlore.dev> <252012.patch.e27c4d3aa29a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252012#discussion_r1308940505
X-GitHub-Login: apfelkuchen6
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/tex/texlive/bin.nix b/pkgs/tools/typesetting/tex/texlive/bin.nix
> @@ -76,26 +112,28 @@ let
> [...]
> -  outputs = [ "out" "doc" "dev" ];
> +  outputs = [ "out" "dev" "man" "info" ]
> +    ++ (builtins.map (builtins.replaceStrings [ "-" ] [ "_" ]) corePackages);
>  
>    nativeBuildInputs = [
>      pkg-config
> -  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
> +  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (with texlive.core; [

```suggestion
  ] ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) (with texlive.bin.core; [
```

There's a typo here
