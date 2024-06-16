From: "Alexnortung" <Alexnortung@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: buildBunModule
Date: Sun, 16 Jun 2024 10:42:54 +0000
Message-ID: <255890.c2171427984@nixpkgs.nixlore.dev>
In-Reply-To: <255890@nixpkgs.nixlore.dev>
References: <255890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255890#issuecomment-2171427984
X-GitHub-Login: Alexnortung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been trying to bundle [my own bun app](https://github.com/Alexnortung/block-busters/blob/main/nix-packages/app.nix).

I think it might be worth to use the `--compile` and `--minify` flag in the build step, so that you do not necessarily need to install all the source code.

For my app, I have the following build and install phas

```nix
  buildPhase = ''
    runHook preBuild

    ln -s ${node_modules}/node_modules ./node_modules
    bun build --compile --minify src/app.ts

    runHook postBuild
  '';

  dontFixup = true;

  installPhase = ''
    runHook preInstall

    mkdir -p $out/bin

    cp ./app $out/bin/${pname}

    runHook postInstall
  '';
```

Is this a good idea or is it better to use bun as a `nativeBuildInput`, such that it can be reused across other packages? If that is the case I still think `--minify` could be worth it.

But yeah, thanks for making this, it really helped me package my app :)
