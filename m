From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openra: 20190314 -> 20230225
Date: Mon, 20 Mar 2023 00:27:41 +0000
Message-ID: <220888.rc1141514051@nixpkgs.nixlore.dev>
In-Reply-To: <220888.patch.af314cf59af8@nixpkgs.nixlore.dev>
References: <220888@nixpkgs.nixlore.dev> <220888.patch.af314cf59af8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220888#discussion_r1141514051
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openra/build-engine.nix b/pkgs/games/openra/build-engine.nix
> @@ -0,0 +1,69 @@
> +{ lib, buildDotnetModule, dotnetCorePackages
> +, SDL2, freetype, openal, lua51Packages
> +}:
> +engine:
> +
> +buildDotnetModule rec {
> +  pname = "openra";
> +  version = "${engine.name}-${engine.version}";

```suggestion
  pname = "openra-${engine.pname}";
  inherit (engine) version;
```

that probably breaks the code that uses pname below but I think the name of the engine belongs more to the package name than its versin
