From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lib.path.subpath.{isValid,normalise}: init
Date: Thu, 15 Dec 2022 11:09:44 +0000
Message-ID: <205190.rc1049510042@nixpkgs.nixlore.dev>
In-Reply-To: <205190.r1218950063@nixpkgs.nixlore.dev>
References: <205190@nixpkgs.nixlore.dev> <205190.r1218950063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205190#discussion_r1049510042
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/path/tests/normalise.nix b/lib/path/tests/normalise.nix
> @@ -0,0 +1,34 @@
> [...]
> +{ libpath, stringsDir }:
> +let
> +  lib = import libpath;
> +  inherit (lib.path.subpath) normalise;
> +
> +  list = builtins.concatMap (name:
> +    let
> +      str = builtins.readFile (stringsDir + "/${name}");

```suggestion
  list = builtins.concatMap (str:
    let
```
