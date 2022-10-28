From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: 0.pre+unstable=2021-08-30 -> unstable-2022-10-22
Date: Fri, 28 Oct 2022 01:07:53 +0000
Message-ID: <197698.rc1007501937@nixpkgs.nixlore.dev>
In-Reply-To: <197698.rc1006319581@nixpkgs.nixlore.dev>
References: <197698@nixpkgs.nixlore.dev> <197698.rc1006319581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197698#discussion_r1007501937
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/uxn/default.nix b/pkgs/applications/emulators/uxn/default.nix
> @@ -21,14 +21,14 @@ stdenv.mkDerivation rec {
>  
>    dontConfigure = true;
>  
> -  # It is easier to emulate build.sh script
> +  patchPhase = ''

**Tradition**. Just follow it, _no questions_.

-------------------------------

Okay, I know this is not a satisfactory answer. Here is the best technical answer I can provide:

The most correct way to use custom `phase`s is

 ```nix
buildPhase = ''
  runHook preBuild

   # insert here the custom code you want

  runHook postBuild
'';
 ```This`runHook` decorating the custom code is because Nixpkgs can be monkey-patched by the end user, via overlays, flakes etc., and these `pre/post` hooks help such _composability_.

-----------------------

The `patchPhase` has another peculiarity:

Usually we (and many other distros, for that matter) provide custom unified diff `.patch` files that modify the source code. These patch files are listed on the `patches = [ XXX.patch YYY.patch ... ];` attribute, and the default  `patchPhase` basically runs `patch -p1 < XXX.patch` on them.

When you rewrite the whole `patchPhase` like this

 ```nix
patchPhase = ''
  runHook prePatch

   # custom patch code, usually some crazy sed/awk one-liner

  runHook postPatch
'';
 ```
you leave no option to apply such `.patch`es, forcing the next developer to write the `patch -p1 < ...` code, effectively duplicating the effort of the default `patchPhase`.

That being said, the best when you want to use some sed-awk dark magic to modify the upstream code is to write it as a `postPatch`.

-------------------------

Now do it.
