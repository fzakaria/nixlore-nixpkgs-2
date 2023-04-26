From: "pbek" <pbek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Wed, 26 Apr 2023 12:41:23 +0000
Message-ID: <223593.c1523354702@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1523354702
X-GitHub-Login: pbek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My own "production" config, that I include, now looks like this:

```nix
{ config, pkgs, inputs, ... }:

let
  pr = import
    (builtins.fetchTarball https://github.com/NixOS/nixpkgs/archive/pull/223593/head.tar.gz)
    # reuse the current configuration
    { config = config.nixpkgs.config; };
in {
  environment.systemPackages = with pkgs; [
    # jetbrains.phpstorm
    (pr.jetbrains.plugins.addPlugins pr.jetbrains.phpstorm [ "github-copilot" ])
    # jetbrains.clion
    (pr.jetbrains.plugins.addPlugins pr.jetbrains.clion [ "github-copilot" ])
    # (pr.jetbrains.plugins.addPlugins pr.jetbrains.pycharm-community [ "github-copilot" ])
    jetbrains.goland
    # (pr.jetbrains.plugins.addPlugins pr.jetbrains.goland [ "github-copilot" ])
  ];
}
```
