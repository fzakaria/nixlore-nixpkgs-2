From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fcitx5-with-addons: fix not found liblua.so
Date: Tue, 06 Dec 2022 11:52:07 +0000
Message-ID: <204642.rc1040874064@nixpkgs.nixlore.dev>
In-Reply-To: <204642.patch.6a2a15948b3c@nixpkgs.nixlore.dev>
References: <204642@nixpkgs.nixlore.dev> <204642.patch.6a2a15948b3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204642#discussion_r1040874064
X-GitHub-Login: Vonfry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix b/pkgs/tools/inputmethods/fcitx5/fcitx5-lua.nix
> @@ -1,10 +1,11 @@
> [...]
> +, stdenv
>  , fetchFromGitHub
>  , cmake
>  , extra-cmake-modules
>  , fcitx5
> -, lua5_3
> -, luaPackage ? lua5_3
> +, luaPackage ? pkgs.lua5_3

```suggestion
, lua5_3
```

And add

```
let
  lua = lua5_3
in
```

Because lua5_3 can work with callPackage and we can use lua in the future when nixpkgs use lua5_3 as default.
