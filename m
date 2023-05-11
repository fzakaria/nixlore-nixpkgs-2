From: "kraftnix" <kraftnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logseq full-text search not working
Date: Thu, 11 May 2023 14:25:15 +0000
Message-ID: <230212.c1544083194@nixpkgs.nixlore.dev>
In-Reply-To: <230212@nixpkgs.nixlore.dev>
References: <230212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230212#issuecomment-1544083194
X-GitHub-Login: kraftnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Issue appears to be related to NODE and Electron versions.

If you run Logseq and trigger a re-index of the graph, you will get the following error
```error
Error: The module '/nix/store/.../share/logseq/resources/app/node_modules/better-sqlite3/build/Release/better_sqlite3.node'
was compiled against a different Node.js version using NODE_MODULE_VERSION 107.
This version of Node.js requries NODE_MODULE_VERSION 110.
Please try re-compiling or re-installing the module.
```

Logseq upstream currently uses Electron `20.3.8`, if you override the electron version for Logseq to `electron_20`, it will work, however `electron_20` is marked as EOL in nixpkgs, so you will also need to add an exception for the insecure package.

I tried using all of the non-EOL electron versions (22-24) and they all throw the NODE version error for bettersqlite3 during re-indexing.

So for a current workaround you can apply this overlay and allow the broken electron package. as well as including the fix from #230234
```nix
final: prev: {
  logseq = prev.logseq.overrideAttrs (oldAttrs: {
    postFixup = ''
      makeWrapper ${prev.electron_20}/bin/electron $out/bin/${oldAttrs.pname} \
        --set "LOCAL_GIT_DIRECTORY" ${prev.git} \
        --add-flags $out/share/${oldAttrs.pname}/resources/app \
        --add-flags "\''${NIXOS_OZONE_WL:+\''${WAYLAND_DISPLAY:+--ozone-platform-hint=auto --enable-features=WaylandWindowDecorations}}" \
        --prefix LD_LIBRARY_PATH : "${prev.lib.makeLibraryPath [ prev.stdenv.cc.cc.lib ]}"
    '';
  });
}
```
You must re-index to get full text search back once you have Logseq with the above override running.
