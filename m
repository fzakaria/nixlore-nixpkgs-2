From: "gekoke" <gekoke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jamesnvc/lsp_server (Prolog)
Date: Sun, 04 Dec 2022 15:41:38 +0000
Message-ID: <195383.c1336443263@nixpkgs.nixlore.dev>
In-Reply-To: <195383@nixpkgs.nixlore.dev>
References: <195383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195383#issuecomment-1336443263
X-GitHub-Login: gekoke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/c7b0317c909c8c49cc0e1c8a44e7e48f355cc537/pkgs/development/compilers/swi-prolog/default.nix already has an example of how one should install Prolog packages. Here's how I did it:
```nix
{ pkgs
, lib
, config
, ...
}:
with lib; let
  cfg = config.modules.dev.prolog;
  lspServer = builtins.fetchTarball {
    name = "swipl-pack-lsp_server";
    url = github:jamesnvc/lsp_server/archive/refs/tags/v2.2.7.zip;
    sha256 = "0aw49ral058xaqv3b5q977i4qhmfywblhzy5hyx81ka11rx40l7c";
  };
  depPath = "${prolog}";
  prolog = (pkgs.swiProlog.override {
    withGui = true;
    extraPacks = map (depPath: "'file://${depPath}'") [
      lspServer
    ];
  });
in
{
  options.modules.dev.prolog = {
    enable = mkEnableOption "SWI-Prolog support";
  };

  config = mkIf cfg.enable {
    home.packages = [prolog];
  };
}
```
