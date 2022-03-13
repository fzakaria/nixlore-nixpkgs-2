From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: autoPatchelfHook / fixDarwinDylibNames only on Linux / Darwin
Date: Sun, 13 Mar 2022 22:29:49 +0000
Message-ID: <163924.c1066195447@nixpkgs.nixlore.dev>
In-Reply-To: <163924@nixpkgs.nixlore.dev>
References: <163924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163924#issuecomment-1066195447
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

None of the other setup hook derivations (i.e. `fixDarwinDylibNames`, but it won't fail on Linux anyway) do it and `makeSetupHook` doesn't seem to support `meta` afaict. What would be the best way of doing that?

```nix
  autoPatchelfHook = (makeSetupHook {
    name = "auto-patchelf-hook";
    deps = [ bintools ];
    substitutions = {
      pythonInterpreter = "${python3.withPackages (ps: [ ps.pyelftools ])}/bin/python";
      autoPatchelfScript = ../build-support/setup-hooks/auto-patchelf.py;
    };
  } ../build-support/setup-hooks/auto-patchelf.sh).overrideAttrs (oa: {
    meta.platforms = lib.platforms.linux;
  });
```

Works but maybe there's a better way?
