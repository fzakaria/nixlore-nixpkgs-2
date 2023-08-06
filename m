From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chayang: init at 0.1.0
Date: Sun, 06 Aug 2023 06:50:07 +0000
Message-ID: <226625.rc1285161518@nixpkgs.nixlore.dev>
In-Reply-To: <226625.patch.47851fa30f24@nixpkgs.nixlore.dev>
References: <226625@nixpkgs.nixlore.dev> <226625.patch.47851fa30f24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226625#discussion_r1285161518
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/chayang/default.nix b/pkgs/tools/wayland/chayang/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +    owner = "~emersion";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-3Vu9/Bu2WQe2Yx/2BK25pEpuPNwX6g3qoFUMznCFHeI=";
> +  };
> +
> +  strictDeps = true;
> +

Ah sorry, seems like the doubled `pkg-config` was indeed needed for working cross. It looks for two different `pkg-config`s - once for `buildPlatform` to find a program from `nativeBuildInputs`, once for `hostPlatform` to find the libraries.

```suggestion

  pkgsBuildBuild = [
    pkg-config
  ];

```
