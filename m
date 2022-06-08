From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-wrapper: Allow user to override -target for clang
Date: Wed, 08 Jun 2022 16:49:08 +0000
Message-ID: <176152.rc892624162@nixpkgs.nixlore.dev>
In-Reply-To: <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
References: <176152@nixpkgs.nixlore.dev> <176152.patch.0fdc72b7e94f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176152#discussion_r892624162
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
> @@ -226,6 +227,7 @@ stdenv.mkDerivation {
>          ln -s ${targetPrefix}g++ $out/bin/${targetPrefix}c++
>        elif [ -e $ccPath/clang++ ]; then
>          wrap ${targetPrefix}clang++ $wrapper $ccPath/clang++
> +        substituteInPlace $ccPath/clang++ --replace setClangTarget=0 setClangTarget=1 --replace clangTarget=none clangTarget=${targetPlatform.config}

```suggestion
        export clangTarget=${targetPlatform.config}
        wrap ${targetPrefix}clang++ $wrapper $ccPath/clang++
```
