From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: rename name to pname&version
Date: Tue, 09 Nov 2021 15:12:51 +0000
Message-ID: <145205.rc745713702@nixpkgs.nixlore.dev>
In-Reply-To: <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
References: <145205@nixpkgs.nixlore.dev> <145205.patch.9480444dae9d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145205#discussion_r745713702
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/insert_dylib/default.nix b/pkgs/os-specific/darwin/insert_dylib/default.nix
> @@ -1,18 +1,22 @@
> [...]
> -        mkdir -p $out/bin
> -        install -m755 Products/Release/insert_dylib $out/bin
> -      '';
> -    meta.platforms = lib.platforms.darwin;
> -  }
> +stdenv.mkDerivation {
> +  pname = "insert_dylib";
> +  version = "unstable-2016.08.28";

Since it is going to change anyway:

```suggestion
  version = "unstable-2016-08-28";
```
