From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidenv: fix libgcc_s.so.1 -> not found
Date: Tue, 18 Apr 2023 03:05:43 +0000
Message-ID: <226489.rc1169441018@nixpkgs.nixlore.dev>
In-Reply-To: <226489.patch.81f75f95692e@nixpkgs.nixlore.dev>
References: <226489@nixpkgs.nixlore.dev> <226489.patch.81f75f95692e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226489#discussion_r1169441018
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/androidenv/tools.nix b/pkgs/development/mobile/androidenv/tools.nix
> @@ -6,7 +6,9 @@ deployAndroidPackage {
>    nativeBuildInputs = [ makeWrapper ]
>      ++ lib.optionals (os == "linux") [ autoPatchelfHook ];
>    buildInputs = lib.optional (os == "linux") (
> -      (with pkgs; [ glibc freetype fontconfig fontconfig.lib])
> +      (with pkgs; [ glibc freetype fontconfig fontconfig.lib
> +        stdenv.cc.cc.libgcc # fix for https://github.com/NixOS/nixpkgs/issues/226357

```suggestion
        stdenv.cc.cc.libgcc or null # fix for https://github.com/NixOS/nixpkgs/issues/226357
```
