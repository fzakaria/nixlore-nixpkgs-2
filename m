From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] services.nix-daemon: refactor into mkRemoteBuilderDesc
Date: Fri, 09 Sep 2022 09:21:17 +0000
Message-ID: <189837.c1241725448@nixpkgs.nixlore.dev>
In-Reply-To: <189837@nixpkgs.nixlore.dev>
References: <189837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189837#issuecomment-1241725448
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you only use the function, you lose the name and type checking of the module system. Effectively you're trying an implementation of [RFC 78](https://github.com/NixOS/rfcs/pull/78).

To implement it without losing functionality and without duplicating code, you could

1. Put the builder submodule in a separate file "remote-builder.nix"
2. Move the `mkRemoteBuilderDesc` logic into remote-builder.nix as an internal option `rendered = mkOption { internal = true; type = types.str; ..... }`. (remove the `machine` param in favor of the `config` module argument)
3. Add a function _somewhere_ `renderRemoteBuilder = machine: (lib.evalModules { modules = [ ./path/to/remote-builder.nix machine ]; }).config.rendered`. Could be `nixos/lib/default.nix` or `nix.passthru`, or somewhere else.
4. Write a unit test and add it to `nixos/tests/all-tests.nix`
5. Document it in the NixOS manual

(1) and (2) can already be implemented without much decision making and enable you to reuse the function without copy-paste. (3) can be put in `nixos/lib/default.nix` as an experimental feature. We have feature flags there. (4) and (5) are trivial.

Fwiw, `renderRemoteBuilder` isn't NixOS-specific, so it should go into a `nix` directory instead. Related discussion: https://github.com/nixpkgs-architecture/issues/issues/5#issuecomment-1228656788
