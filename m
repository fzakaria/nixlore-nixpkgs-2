From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: remove static library from the output
Date: Sun, 18 Oct 2020 00:17:28 +0000
Message-ID: <99645.rc506998384@nixpkgs.nixlore.dev>
In-Reply-To: <99645.patch.28adb93aae77@nixpkgs.nixlore.dev>
References: <99645@nixpkgs.nixlore.dev> <99645.patch.28adb93aae77@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99645#discussion_r506998384
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sentencepiece/default.nix b/pkgs/development/libraries/sentencepiece/default.nix
> @@ -1,9 +1,9 @@
> -{ lib
> +{ stdenv
>  , fetchFromGitHub
> -, stdenv
>  , cmake
>  , gperftools
>  
> +, enableStatic ? false

there should be a related:
```
  sentencepiece = super.sentencepiece.override {
    enableStatic =  true;
  };
```
in `pkgs/top-level/static.nix`
