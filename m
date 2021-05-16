From: "dlesl" <dlesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Sun, 16 May 2021 13:22:11 +0000
Message-ID: <122633.c841816473@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-841816473
X-GitHub-Login: dlesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gleber This `buildRebar3` will only be able to build projects that are valid as rebar3 `deps`, ie. single-app libs. I think building releases and escripts is what we need to tackle next (in a new PR). For example we could modify `rebar3Relx` to accept the `beamDeps` argument, so we can pass in precompiled deps. I think `rebar3 release` will work out-of-the-box with this setup, but `rebar3 escriptize` uses a different method to resolve dependencies that doesn't play nice with ERL_LIBS, so that will take a bit more work (with the current `_checkouts`/recompile everything solution as an interim solution).

`rebar3Relx` compiles an entire umbrella project in one go, but there's another way we could go about things which I think has a lot of potential, namely building each app in the project individually with `buildRebar3`. This has nice properties such as letting nix do fine-grained change detection and also lets nix build all of the apps in parallel (as far as inter-app dependencies allow). I think this could be really useful in monorepo setups. I've attached a demonstration of what I mean below (in the context of your `buildRebar3-test-app` repo). The other thing I had to change to build it was to change the deps to use the style output by erlang-nix/rebar3_nix#2, since cowboy has a compile-time dependency on cowlib. I put everything into one file so it's a bit of a mess.

default.nix
```nix
let
  pkgs = import (builtins.fetchTarball
    "https://github.com/dlesl/nixpkgs/archive/rebar3-bare-compile2.tar.gz") { };
  depsFn = { builder, fetchHex, fetchFromGitHub }: rec {
    ranch = builder {
      name = "ranch";
      version = "1.7.1";
      src = fetchHex {
        pkg = "ranch";
        version = "1.7.1";
        sha256 = "sha256-RR2FJ3h99xbZncNhYvygWTSRXbC2FBu9rC6o08evx9c=";
      };
      beamDeps = [ ];
    };
    cowlib = builder {
      name = "cowlib";
      version = "2.9.1";
      src = fetchHex {
        pkg = "cowlib";
        version = "2.9.1";
        sha256 = "sha256-5BddwkCnDZlhVhYIkeHGIjjt4XKeRXQL3TgGTa1HYXA=";
      };
      beamDeps = [ ];
    };
    cowboy = builder {
      name = "cowboy";
      version = "2.8.0";
      src = fetchHex {
        pkg = "cowboy";
        version = "2.8.0";
        sha256 = "sha256-RkPk+6dKyW1NFSx1gD3m+tCz+l3zVMca/dbL7rFfrIo=";
      };
      beamDeps = [ cowlib ranch ];
    };
    lager = builder {
      name = "lager";
      version = "3.9.1";
      src = fetchHex {
        pkg = "lager";
        version = "3.9.1";
        sha256 = "sha256-P1m6daBKmeXxi/kcifRtzlNvg8bLQV/ibm51pivvN9w=";
      };
      beamDeps = [ ];
    };
  };
  deps = builtins.attrValues (depsFn {
    inherit (pkgs) fetchHex fetchFromGitHub;
    builder = pkgs.beamPackages.buildRebar3;
  });
  appsDirs = pkgs.lib.filterAttrs (_: type: type == "directory")
    (builtins.readDir ./apps);
  mkApp = name: src:
    pkgs.beamPackages.buildRebar3 {
      inherit name src;
      beamDeps = deps;
      version = "none";
    };
  apps = pkgs.lib.mapAttrsToList mkApp
    (pkgs.lib.mapAttrs (name: _: ./apps + "/${name}") appsDirs);

in pkgs.stdenvNoCC.mkDerivation {
  name = "test-app";
  version = "0";
  buildInputs = with pkgs; [ makeWrapper ] ++ apps;
  unpackPhase = "true";
  installPhase = ''
    mkdir -p $out/bin
    cat <<EOF > $out/bin/test-app
    #!${pkgs.erlang}/bin/escript

    main(Args) ->
      myapp:main(Args).
    EOF
    chmod +x $out/bin/test-app
    wrapProgram $out/bin/test-app --set ERL_LIBS "$ERL_LIBS"
  '';
}
```
