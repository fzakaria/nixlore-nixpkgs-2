From: "lblasc" <lblasc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] lua-packages.nix: use makeScopeWithSplicing
Date: Wed, 02 Nov 2022 22:44:08 +0000
Message-ID: <187934.rc1012358188@nixpkgs.nixlore.dev>
In-Reply-To: <187934.rc1008685665@nixpkgs.nixlore.dev>
References: <187934@nixpkgs.nixlore.dev> <187934.rc1008685665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187934#discussion_r1012358188
X-GitHub-Login: lblasc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
> @@ -5,140 +5,123 @@
> [...]
> +
> +self:
>  
>  let
> -  packages = (self:
> -
> -    let
> -      callPackage = pkgs.newScope self;

`packageOverrides` are broken after this PR, @Artturin any idea how to resolve this ?

```
    luajit =
      let
        packageOverrides = self: super: rec {
          box = super.callPackage ./pkgs/lua-modules/box { inherit exc };
          exc = super.callPackage ./pkgs/lua-modules/exc { };
          ...
        };
      in
      super.luajit.override {
        inherit packageOverrides;
        self = luajit;
      };
```

error:
```
error: attribute 'callPackage' missing

       at overlays.nix:

          203|         packageOverrides = self: super: rec {
          204|           box = super.callPackage ./pkgs/lua-modules/box { inherit exc; };
             |                 ^
(use '--show-trace' to show detailed location information)
```
