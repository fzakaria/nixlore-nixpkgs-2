From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mold: wrap with ld-wrapper
Date: Fri, 02 Dec 2022 22:05:10 +0000
Message-ID: <172452.c1335903570@nixpkgs.nixlore.dev>
In-Reply-To: <172452@nixpkgs.nixlore.dev>
References: <172452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172452#issuecomment-1335903570
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the updated self contained version of the hack that people can vendor (don't use `path` if you're in nixpkgs). But the problem I have now is that there is pervasive assumption throughout the scripts that `ld` is the platform-specific linker; that is, `${mold}/bin/ld` is `ld64.mold`.


```
 » clang -fuse-ld=mold test.c                    
mold: fatal: unknown command line option: -z
clang-11: error: linker command failed with exit code 1 (use -v to see invocation)
```

The wrapper injected that flag because it was supported on the ELF targeting one, which is wrong. Cause:
https://github.com/nixos/nixpkgs/blob/549e08c8e8a0e79952227c3300702d3d0fbb71a8/pkgs/build-support/bintools-wrapper/default.nix#L272-L281

```nix
# Kinda evil wrapper for mold to get all the nix flags but whatever, it works
{ mold
, wrapBintoolsWith
, path
}:
(wrapBintoolsWith {
  bintools = mold;
}).overrideAttrs (old: {
  # for baffling reasons postInstall is not getting run. no idea, buddy.
  installPhase = old.installPhase + ''
      for variant in ld.mold ld64.mold; do
        # XXX: probably broken with cross compilation, w/e
        local underlying=$ldPath/$variant
        [[ -e "$underlying" ]] || continue
        wrap $variant ${path}/pkgs/build-support/bintools-wrapper/ld-wrapper.sh $underlying
      done
  '';
})
```
