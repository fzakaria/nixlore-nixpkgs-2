From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] blender: install with python3Packages.requests, fixes #97250
Date: Sat, 10 Apr 2021 08:38:53 +0000
Message-ID: <118987.rc611017294@nixpkgs.nixlore.dev>
In-Reply-To: <118987.patch.5f0592acd8ff@nixpkgs.nixlore.dev>
References: <118987@nixpkgs.nixlore.dev> <118987.patch.5f0592acd8ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118987#discussion_r611017294
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/blender/default.nix b/pkgs/applications/misc/blender/default.nix
> @@ -63,6 +65,7 @@ stdenv.mkDerivation rec {
>      ++ optional cudaSupport cudatoolkit
>      ++ optional colladaSupport opencollada
>      ++ optional spaceNavSupport libspnav;
> +  propagatedBuildInputs = with python3Packages; [ numpy requests ];

```suggestion
  pythonPath = with python3Packages; [ numpy requests ];
```
I believe that's the proper attribute since blender is not a python library.  https://github.com/NixOS/nixpkgs/issues/118410#issuecomment-813017540
