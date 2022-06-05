From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gobject-introspection: support cross-compilation
Date: Sun, 05 Jun 2022 21:26:12 +0000
Message-ID: <176464.rc889738817@nixpkgs.nixlore.dev>
In-Reply-To: <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
References: <176464@nixpkgs.nixlore.dev> <176464.patch.163ffce31d78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176464#discussion_r889738817
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/prelink/default.nix b/pkgs/development/tools/misc/prelink/default.nix
> @@ -1,20 +1,37 @@
> [...]
> +{ stdenv, lib, fetchgit, autoreconfHook
> +, libelf, libiberty
> +}:
>  
>  stdenv.mkDerivation rec {
>    pname = "prelink";
> -  version = "20130503";
> +  version = "2019-6-24-" + lib.substring 0 7 src.rev;

```suggestion
  version = "unstable-2019-6-24";
```
