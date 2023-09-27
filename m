From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pzip: init at 0.2.0
Date: Wed, 27 Sep 2023 09:22:44 +0000
Message-ID: <257498.rc1338323213@nixpkgs.nixlore.dev>
In-Reply-To: <257498.patch.b75f6fb5db2f@nixpkgs.nixlore.dev>
References: <257498@nixpkgs.nixlore.dev> <257498.patch.b75f6fb5db2f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257498#discussion_r1338323213
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pz/pzip/package.nix b/pkgs/by-name/pz/pzip/package.nix
> @@ -0,0 +1,34 @@
> +{ lib
> +, buildGo121Module

Maybe you want to follow the "[Changing implicit attribute defaults](https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md#changing-implicit-attribute-defaults)" guide and replace `buildGo121Module` with the generic `buildGoModule` and add the following part to the `pkgs/top-level/all-packages.nix` file:
```nix
  pzip = callPackage ../by-name/pz/pzip/package.nix {
    buildGoModule = buildGo121Module;
  };
```

```suggestion
, buildGoModule
```
