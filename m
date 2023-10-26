From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] blender: implement multiple versions, move to fetchFromGitea
Date: Thu, 26 Oct 2023 08:21:11 +0000
Message-ID: <257780.rc1372775676@nixpkgs.nixlore.dev>
In-Reply-To: <257780@nixpkgs.nixlore.dev>
References: <257780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257780#discussion_r1372775676
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/derivation.nix b/pkgs/applications/misc/blender/derivation.nix
> @@ -0,0 +1,280 @@
> [...]
> +    ++ lib.optional cudaSupport cudaPackages.cudatoolkit
> +    ++ lib.optional colladaSupport opencollada
> +    ++ lib.optional spaceNavSupport libspnav;
> +  pythonPath = with pythonPackages; [ numpy requests zstandard ];
> +
> +  postPatch = ''
> +  '' +
> +    (if stdenv.isDarwin then ''

```suggestion
  postPatch = (if stdenv.isDarwin then ''
```
