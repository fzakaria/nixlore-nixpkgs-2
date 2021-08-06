From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: mattermost: split and build webapp from source
Date: Fri, 06 Aug 2021 09:07:14 +0000
Message-ID: <126629.c894119867@nixpkgs.nixlore.dev>
In-Reply-To: <126629@nixpkgs.nixlore.dev>
References: <126629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126629#issuecomment-894119867
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, last update, I gave a shot to the FOD with the following expression
```
  node_modules = stdenv.mkDerivation {
    pname = "${pname}-modules";
    inherit version src;
    buildInputs = [ nodejs-16_x ];
    configurePhase = ''
      export HOME=$(mktemp -d)
    '';
    buildPhase = ''
      npm install
    '';
    installPhase = ''
      cp -r node_modules $out
    '';
    impureEnvVars = lib.fetchers.proxyImpureEnvVars;
    outputHashAlgo = "sha256";
    outputHashMode = "recursive";
    outputHash = "sha256-ID7sStzMln4K+PLplAedC0DOK0q1abqzL6j1u7wDyVI";

    postBuild = ''
      cp -r $out/deps/mattermost-webapp-modules/node_modules/* $out/node_modules/
    '';
  };
```
the output hash changes, it's not reproducible.

I think this should just be retried on future updates of mattermost, if the yarn vs npm behavior difference persists, perhaps something like npmlock2nix will solve it.
