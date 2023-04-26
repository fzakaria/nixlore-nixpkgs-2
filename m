From: "tymscar" <tymscar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] jetbrains: add plugin support
Date: Wed, 26 Apr 2023 20:12:50 +0000
Message-ID: <223593.c1523989133@nixpkgs.nixlore.dev>
In-Reply-To: <223593@nixpkgs.nixlore.dev>
References: <223593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223593#issuecomment-1523989133
X-GitHub-Login: tymscar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working using @pbek's example for webstorm as well, slightly modified:

```nix
{ config, pkgs, inputs, ... }:

let
  prForJBPlugins = import
    (builtins.fetchTarball {
      url = https://github.com/NixOS/nixpkgs/archive/pull/223593/head.tar.gz;
      sha256 = "sha256:1wc70sq3nzk58kp9bbzlw2f57df02d7jclf5dhqc2sr0jk3psiaf";
    })
    {
      config = config.nixpkgs.config;
      localSystem = { system = "x86_64-linux"; };
    };
in {
  environment.systemPackages = with pkgs; [
    (prForJBPlugins.jetbrains.plugins.addPlugins prForJBPlugins.jetbrains.webstorm [ "github-copilot" ])
  ];
}
```
