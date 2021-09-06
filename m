From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freeimage: support cross-compilation
Date: Mon, 06 Sep 2021 10:08:08 +0000
Message-ID: <136870.rc702779297@nixpkgs.nixlore.dev>
In-Reply-To: <136870.patch.4f4ab52f4fde@nixpkgs.nixlore.dev>
References: <136870@nixpkgs.nixlore.dev> <136870.patch.4f4ab52f4fde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136870#discussion_r702779297
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/freeimage/default.nix b/pkgs/development/libraries/freeimage/default.nix
> @@ -18,6 +18,13 @@ stdenv.mkDerivation {
>    prePatch = "rm -rf Source/Lib* Source/OpenEXR Source/ZLib";
>    patches = [ ./unbundle.diff ];
>  
> +  postPatch = ''

```suggestion
  # To support cross compilation, use the correct `pkg-config`.
  postPatch = ''
```
