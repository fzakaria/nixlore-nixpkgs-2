From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autogen: fix patchelf invocation to remove generic build path from rpath
Date: Wed, 09 Jun 2021 01:28:49 +0000
Message-ID: <106758.rc647900903@nixpkgs.nixlore.dev>
In-Reply-To: <106758.patch.268a9aecdcde@nixpkgs.nixlore.dev>
References: <106758@nixpkgs.nixlore.dev> <106758.patch.268a9aecdcde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106758#discussion_r647900903
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/autogen/default.nix b/pkgs/development/tools/misc/autogen/default.nix
> @@ -79,7 +79,7 @@ stdenv.mkDerivation rec {
>    '' + stdenv.lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
>      # remove /build/** from RPATHs

```suggestion
    # remove build directory (/build/**, or /tmp/nix-build-**) from RPATHs
```
might make it a little more clear why this change was needed
