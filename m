From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: lib.modules: usage of newly-private `pushDownProperties` function
Date: Mon, 19 Jun 2023 14:38:27 +0000
Message-ID: <238592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238592
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

3633bf98be70af326056ebc87a9adedd0e8a24c7 has turned a number of `lib.modules` functions private, such that the functions can still be used, but will print the following warning upon invocation:
```
warning: External use of `lib.modules.pushDownProperties` is deprecated. If your use case isn't covered by non-deprecated functions, we'd like to know more and perhaps support your use case well, instead of providing access to these low level functions. In this case please open an issue in https://github.com/nixos/nixpkgs/issues/.
```
This issue is reporting one use case of `pushDownProperties` I think is worth considering. I've asked around (unsuccessfully) for a non-`lib.modules` alternative style of writing modules like the example below.

Please read the example for my motivation and usage of `pushDownProperties`.

### Notify maintainers

@roberth

### Commented example usage
```nix
{ config, lib, ... }:

with lib;
let
  cfg = config.services.foo;

  submodule = types.submodule ({ name, ... }: {
    options = {
      enable = mkEnableOption "foo-${name}";
      name = mkOption {
        type = types.str;
        default = name;
      };
    };
  });

  # all instance configuration is together in just one function!
  mkService = cfg: {
    users.users."foo-${cfg.name}" = {};
    systemd.services."foo-${cfg.name}2" = {};
    systemd.services."foo-${cfg.name}" = {};
  };
in {
  options.services.foo = mkOption {
    type = types.attrsOf submodule;
    default = {};
  };

  # Ideally this would work, but because `serviceConfig` *could* set `config.services.foo`,
  # evaluating `cfg` at the top of this file requires evaluating `config`, which is infinite recursion.
  /*config =
    let
      enabled = filterAttrs (k: v: v.enable) cfg;
      serviceConfig = mkMerge (mapAttrsToList mkService enabled);
    in mkMerge [
      serviceConfig

      {
        services.foo = {
          bar = {};
          quux = {};
        };
      }
    ];*/

  # There are other styles of writing this, but I find them less readable, e.g.
  # (untested sketches, only structure is relevant)
  #
  # config =
  #   let
  #     enabled = ...;
  #   in {
  #     systemd = mkMerge (mapAttrsToList mkSystemdOptions enabled);
  #     users = mkMerge (mapAttrsToList mkUserOptions enabled);
  #   };
  #
  # or
  #
  # config = {
  #   systemd = mapAttrs (k: v: mkSystemdConfig v) enabled;
  #   users = mapAttrs (...) enabled;
  # };
  #
  # but these require generating the systemd and user configuration separately, in contrast to `mkService` above.
  # I can't do `{ inherit (genConfig) systemd users; }` either, because the generated config might contain `mkIf`/`mkMerge`.

  # Instead, I was doing this: resolve one level of `mkMerge` with `pushDownProperties` and then select
  # the top-level attributes passed onto config, so that this assignment can never influence
  # `config.services.foo`, and thus avoid infinite recursion.
  #
  # I find the following style of module writing much more natural once there are multiple levels of nested plurality
  # (e.g. multiple deployments containing a configurable selection of services, with some of them spawning
  #  a configurable number of instances), but it has felt a bit hacky due to the use of lib.modules.
  # In this variant, it also only works for top-level options, but it could be extended to exclude only
  # `services.foo` instead of the entire `config.services`.
  #
  # Unfortunately, `pushDownProperties` has been turned private (public, but you get a trace warning
  # when invoked). are there alternatives?
  config =
    let
      enabled = filterAttrs (k: v: v.enable) cfg;
      serviceConfig = mapAttrsToList mkService enabled;

      merge = attrs: mapAttrs
        (k: mkMerge)
        (zipAttrs attrs);
      config = merge (concatMap modules.pushDownProperties serviceConfig);
    in {
      services.foo = {
        bar = {};
        quux = {};
      };

      users = config.users or {};
      systemd = config.systemd or {};
    };
}
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/238592
