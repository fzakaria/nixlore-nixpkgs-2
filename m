From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popcorntime: init at 0.4.9
Date: Fri, 03 Jun 2022 03:37:45 +0000
Message-ID: <168121.rc888583798@nixpkgs.nixlore.dev>
In-Reply-To: <168121.rc885561959@nixpkgs.nixlore.dev>
References: <168121@nixpkgs.nixlore.dev> <168121.rc885561959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168121#discussion_r888583798
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/popcorntime/default.nix b/pkgs/applications/video/popcorntime/default.nix
> @@ -0,0 +1,81 @@
> [...]
> +    src = fetchurl {
> +      url = "https://dl.nwjs.io/v${version}/nwjs-v${version}-linux-x64.tar.gz";
> +      sha256 = "sha256-LUs6wfQkpW8zH6WQOTcxSVOFGbQGtNg9EuiYGCsI3SQ=";
> +    };
> +  });
> +
> +
> +in (import ./node.nix {

I don't really like mkYarnPackage as it's not super intuitive.
You most probably have to override the buildPhase and the postConfigurePhase.
in hedgedoc they do
```
  postConfigure = ''
    rm deps/HedgeDoc/node_modules
    cp -R "$node_modules" deps/HedgeDoc
    chmod -R u+w deps/HedgeDoc
  '';

  buildPhase = ''
    runHook preBuild

    cd deps/HedgeDoc

    pushd node_modules/sqlite3
    export CPPFLAGS="-I${nodejs}/include/node"
    npm run install --build-from-source --nodedir=${nodejs}/include/node
    popd

    pushd node_modules/esbuild
    rm bin/esbuild
    ln -s ${lib.getBin esbuild-hedgedoc}/bin/esbuild bin/
    popd

    npm run build

    patchShebangs bin/*

    runHook postBuild
  '';
```

the way mkYarnPackage works is that it puts all the dependencies inside a `deps` directory, even the current package that you are building.
This is why they are cd'ing into the deps/hedgedoc

most likely you have to cd into `deps/popcorntime` and do a `yarn build` there.
You might have to cp the resulting dist directory into $out.
I know it's not super intuitive, but if you need to make mkYarnPackage work, you just need to `ls -lah` at some points to verify the directory structure and verify that all is needed.
In the case of hedgedoc they have additional dependencies that they needed to bring (esbuild and sqlite), hopefully you don't have to do the same dance.

of course, feel free to post any logs that look weird to you.
