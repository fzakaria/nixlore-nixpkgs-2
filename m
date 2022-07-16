From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bzip2: fix hardcoded version
Date: Sat, 16 Jul 2022 22:04:58 +0000
Message-ID: <181708.rc922725655@nixpkgs.nixlore.dev>
In-Reply-To: <181708.patch.b390eb96c268@nixpkgs.nixlore.dev>
References: <181708@nixpkgs.nixlore.dev> <181708.patch.b390eb96c268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181708#discussion_r922725655
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/bzip2/default.nix b/pkgs/tools/compression/bzip2/default.nix
> @@ -25,6 +28,19 @@ stdenv.mkDerivation rec {
> [...]
> +      --- configure.ac
> +      +++ configure.ac
> +      @@ -3,3 +3,3 @@
> +      -AC_INIT([bzip2], [1.0.6], [Julian Seward <jseward@bzip.org>])
> +      +AC_INIT([bzip2], [${version}], [Julian Seward <jseward@bzip.org>])
> +       BZIP2_LT_CURRENT=1
> +      -BZIP2_LT_REVISION=6
> +      +BZIP2_LT_REVISION=${revision}

```suggestion
      +BZIP2_LT_REVISION=${lib.versions.patch version}
```
