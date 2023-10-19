From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-music: use system electron
Date: Thu, 19 Oct 2023 13:24:59 +0000
Message-ID: <260995.c1770985395@nixpkgs.nixlore.dev>
In-Reply-To: <260995@nixpkgs.nixlore.dev>
References: <260995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260995#issuecomment-1770985395
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess this package should be marked as broken on darwin, as every other package calling `electron-builder` in nixpkgs.

If anyone is interested in Darwin support, there is a fix, though. `electronDist` should point to the folder containing a **writable** `Electron.app`, and `installPhase` should just copy the modified `YouTube Music.app` to `$out`. No `postFixup` is required.

```nix
  postBuild = ''
    cp -R ${electron}/Applications/Electron.app Electron.app
    chmod -R u+w Electron.app
    npm exec electron-builder -- \
      --dir \
      -c.electronDist=. \
      -c.electronVersion=${electron.version}
  '';
  
  installPhase = ''
    runHook preInstall

    mkdir -p $out/{Applications,bin}
    mv pack/mac*/*.app $out/Applications
    makeWrapper $out/Applications/*.app/Contents/MacOS/* $out/bin/youtube-music

    runHook postInstall
  '';
```
