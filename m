From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Various strictDeps and cross fixes
Date: Tue, 26 Oct 2021 13:02:51 +0000
Message-ID: <142602.rc736514791@nixpkgs.nixlore.dev>
In-Reply-To: <142602.rc735380484@nixpkgs.nixlore.dev>
References: <142602@nixpkgs.nixlore.dev> <142602.rc735380484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142602#discussion_r736514791
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/graphviz/base.nix b/pkgs/tools/graphics/graphviz/base.nix
> @@ -41,11 +41,18 @@ stdenv.mkDerivation {
> [...]
> +  nativeBuildInputs = [
> +    autoreconfHook
> +    pkg-config
> +    python3
> +    bison
> +    flex
> +    gettext
> +    libtool

```nix
  autoreconfHook = callPackage (
    { makeSetupHook, autoconf, automake, gettext, libtool }:
    makeSetupHook
      { deps = [ autoconf automake gettext libtool ]; }
      ../build-support/setup-hooks/autoreconf.sh
  ) { };

```
gettext too it seems
