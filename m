From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] blender: Switch to OpenColorIO 2.x
Date: Sun, 20 Jun 2021 16:20:45 +0000
Message-ID: <127522.rc654957841@nixpkgs.nixlore.dev>
In-Reply-To: <127522.patch.a1d1b7e2849b@nixpkgs.nixlore.dev>
References: <127522@nixpkgs.nixlore.dev> <127522.patch.a1d1b7e2849b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127522#discussion_r654957841
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/opencolorio/1.x.nix b/pkgs/development/libraries/opencolorio/1.x.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  outputs = [ "bin" "out" "dev" ];
> +
> +  # TODO: Investigate whether git can be dropped: It's only used to apply patches
> +  nativeBuildInputs = [ cmake pkg-config git ];
> +
> +  buildInputs = [ lcms2 tinyxml ] ++ optional stdenv.isDarwin boost;

```suggestion
  buildInputs = [ lcms2 tinyxml ] ++ lib.optional stdenv.isDarwin boost;
```
