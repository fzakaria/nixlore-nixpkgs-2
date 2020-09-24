From: "JamesReynolds" <JamesReynolds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Latest google terraform provider versions don't build?
Date: Thu, 24 Sep 2020 15:07:41 +0000
Message-ID: <95886.c698405591@nixpkgs.nixlore.dev>
In-Reply-To: <95886@nixpkgs.nixlore.dev>
References: <95886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95886#issuecomment-698405591
X-GitHub-Login: JamesReynolds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found a solution to this, the problem occurs because "${name}" is used within a string in "go-modules" and "${go-modules}" is used within a string in "configurePhase".

I added something like this to my overlay (I'm using minio):

```
    go-modules = super.stdenv.mkDerivation (let modArgs = {
          name = "minio-${version}-go-modules";
          nativeBuildInputs = [ super.go super.git super.cacert ];
          inherit src;
          patches = [];
          preBuild = "";
          sourceRoot = "";
          GO111MODULE = "on";
          impureEnvVars = super.lib.fetchers.proxyImpureEnvVars ++ [
            "GIT_PROXY_COMMAND" "SOCKS_SERVER"
          ];
          configurePhase = ''
            runHook preConfigure

            export GOCACHE=$TMPDIR/go-cache
            export GOPATH="$TMPDIR/go"
            cd "./"
            runHook postConfigure
          '';
          buildPhase = ''
            runHook preBuild
            go mod vendor
            mkdir -p vendor
            runHook postBuild
          '';
          installPhase = ''
            runHook preInstall
            # remove cached lookup results and tiles
            cp -r --reflink=auto vendor $out
            runHook postInstall
          '';
          dontFixup = true;
        }; in modArgs // (
            {
              outputHashMode = "recursive";
              outputHashAlgo = "sha256";
              outputHash = "1d8wd5p6005v0cvq88124hvz15raha9gkym0pwymcjh6wr9k7x46";
            }
        ));
        configurePhase = ''
          runHook preConfigure
          export GOCACHE=$TMPDIR/go-cache
          export GOPATH="$TMPDIR/go"
          export GOSUMDB=off
          export GOPROXY=off
          cd "$modRoot"
          rm -rf vendor
          ln -s ${go-modules} vendor
          runHook postConfigure
        '';
```

Its far from ideal - unfortunately I can't find a way to hook and pull out the modules to push into the configure phase without copying all of the code to build the modules. It works... but its not great.
