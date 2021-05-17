From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] OpenModelica 1.17.0 package
Date: Mon, 17 May 2021 16:16:24 +0000
Message-ID: <122828.rc633672740@nixpkgs.nixlore.dev>
In-Reply-To: <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
References: <122828@nixpkgs.nixlore.dev> <122828.patch.5c8561f11aac@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122828#discussion_r633672740
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix b/pkgs/applications/science/misc/openmodelica/mkderivation/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  inherit preBuild;
> +  inherit makeFlags installFlags;
> +
> +  src = fetchgit (import ./src-main.nix);
> +  version = "1.17.0";
> +
> +  nativeBuildInputs = pkg.nativeBuildInputs ++
> +    [autoconf automake libtool cmake autoreconfHook];

```suggestion
  nativeBuildInputs = pkg.nativeBuildInputs
    ++ [ autoconf automake libtool cmake autoreconfHook ];
```
