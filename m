From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zig Issue Tracking
Date: Tue, 15 Aug 2023 05:35:31 +0000
Message-ID: <248016.c1678448772@nixpkgs.nixlore.dev>
In-Reply-To: <248016@nixpkgs.nixlore.dev>
References: <248016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248016#issuecomment-1678448772
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

in case it helps anyone generalize cross compilation, here's an overlay i've been using for `mepo` the past few weeks (x86_64 build, aarch64 host):
```nix
  mepo = (super.mepo.override {
    # nixpkgs mepo correctly puts `zig_0_11.hook` in nativeBuildInputs,
    # but for some reason that tries to use the host zig instead of the build zig.
    zig_0_11 = buildPackages.zig_0_11;
  }).overrideAttrs (upstream: {
    nativeBuildInputs = upstream.nativeBuildInputs ++ [
      # zig hardcodes the /lib/ld-linux.so interpreter which breaks nix dynamic linking.
      # this shouldn't have to be buildPackages.autoPatchelfHook...
      # but without specifying `buildPackages` the host coreutils ends up on the builder's path and breaks things
      buildPackages.autoPatchelfHook

      # zig hard-codes `pkg-config` inside lib/std/build.zig
      (buildPackages.writeShellScriptBin "pkg-config" ''
        exec $PKG_CONFIG $@
      '')
    ];
    
    # somehow the `-isystem` paths are subtly different, not sure if zig issue, SDL quirk, or weirdness in my pkg-config hack
    postPatch = (upstream.postPatch or "") + ''
      substituteInPlace src/sdlshim.zig \
        --replace 'cInclude("SDL2/SDL2_gfxPrimitives.h")' 'cInclude("SDL2_gfxPrimitives.h")' \
        --replace 'cInclude("SDL2/SDL_image.h")' 'cInclude("SDL_image.h")' \
        --replace 'cInclude("SDL2/SDL_ttf.h")' 'cInclude("SDL_ttf.h")'
      substituteInPlace build.zig \
        --replace 'step.linkSystemLibrary("curl")' 'step.linkSystemLibrary("libcurl")' \
        --replace 'exe.install();' 'exe.install(); if (true) { return; } // skip tests when cross compiling'
    '';
    
    zigBuildFlags = [ "-Dtarget=aarch64-linux-gnu" ];
    dontUseZigCheck = true;
    # skip the mepo -docman self-documenting invocation
    postInstall = ''
      install -d $out/share/man/man1
    '';
  });
```

super hacky, but that overlay's worked for zig 0.9, 0.10 and 0.11 (mepo 1.1.0, 1.1.2, 1.2.0 respectively) so it's not particularly volatile. zig isn't my expertise, but i'm happy to try ideas, lend eyes or do testing for any PRs that let me shrink this overlay 😉 feels like if the pkg-config hacks could be removed, the rest could be cleaned up enough to meet nixpkgs quality.
