From: "jonathan-conder" <jonathan-conder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Sun, 17 Sep 2023 12:24:37 +0000
Message-ID: <163080.c1722465663@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-1722465663
X-GitHub-Login: jonathan-conder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Of course, this won't work since the home directory won't be readable. Does it expect the user to `chmod 755` their home directory, or is there something I'm missing here?

AccountsService runs as root so it can see the icon just fine. But GDM can't. In theory AccountsService could copy `.face` into `/var/lib/AccountsService/icons` but it doesn't seem to do that currently.

Here is another approach which avoids writing anything to `/var/lib`:
```nix
{config, lib, pkgs, ...}: let
  inherit (lib) types;

  iconOptions.options.icon = lib.mkOption {
    type = types.nullOr types.path;
    default = null;
  };

  users = lib.filterAttrs (_: value: value.icon != null) config.users.users;
  iconLinks = lib.mapAttrsToList (name: value: "ln -s ${value.icon} ${name}") users;
  icons = pkgs.runCommand "user-icons" {} ''
    mkdir $out
    cd $out
    ${builtins.concatStringsSep "\n" iconLinks}
  '';

  templateText = lib.generators.toINI {} {
    User.Icon = "${icons}/\${USER}";
  };
  templateFile = pkgs.writeText "user-template" templateText;
  templateDir = "share/accountsservice/user-templates";

  templates = pkgs.runCommand "user-templates" { meta.priority = 0; } ''
    mkdir -p $out/${templateDir}
    cd $out/${templateDir}

    ln -s ${templateFile} administrator
    ln -s ${templateFile} standard
  '';
in {
  options.users.users = lib.mkOption {
    type = types.attrsOf (types.submodule iconOptions);
  };

  config.environment.systemPackages = [templates];
}
```
It creates an `icons` package with links `name -> users.users.${name}.icon`, then uses [this feature](https://gitlab.freedesktop.org/accountsservice/accountsservice/-/merge_requests/77) to set the default icon to `${icons}/$USER`. That's in the nix store so it should be world-readable.
