From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buildBunModule
Date: Sun, 16 Jun 2024 12:36:03 +0000
Message-ID: <255890.c2171513443@nixpkgs.nixlore.dev>
In-Reply-To: <255890@nixpkgs.nixlore.dev>
References: <255890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255890#issuecomment-2171513443
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, I compared the output of using `--compile` and not using it. And it seems to be much better to use it without `--compile`. Here is the final build and install phase

```nix
  buildPhase = ''
    runHook preBuild

    ln -s ${node_modules}/node_modules ./
    bun build --minify --target bun src/app.ts > app.js

    runHook postBuild
  '';

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin

    cp app.js $out/app.js

    # bun is referenced naked in the package.json generated script
    makeBinaryWrapper ${bun}/bin/bun $out/bin/$pname \
      --add-flags "run --prefer-offline --no-install $out/app.js"

    runHook postInstall
  '';
```

I know that this is only for compiling a single entrypoint without a custom build script. But I think it is worth sharing anyway.
