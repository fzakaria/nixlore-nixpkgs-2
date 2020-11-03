From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode.fhs: add buildFHSUserEnv wrapped version
Date: Tue, 03 Nov 2020 01:39:51 +0000
Message-ID: <99968.c720846921@nixpkgs.nixlore.dev>
In-Reply-To: <99968@nixpkgs.nixlore.dev>
References: <99968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99968#issuecomment-720846921
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer I use `home-manager` as a NixOS module so don't have `home-manager` directly available. I added overrides for `vscode` and `vscode-extensions` (not sure if both are necessary or if one will get in the way) in the way I normally override packages, though.

```nix
{
  nixpkgs.overlays = [
    (self: super: {
      vscode = (import (builtins.fetchTarball {
        url =
          "https://github.com/jonringer/nixpkgs/archive/34dc29b45c5f560c32b65937c265016f526be9fc.tar.gz";
        sha256 = "0p90nlia627hqn14rrs4bpbpn4bb1mjicddhc7av9lpkcy5c3l4h";
      }) { config = { allowUnfree = true; }; }).vscode;

      vscode-extensions = (import (builtins.fetchTarball {
        url =
          "https://github.com/jonringer/nixpkgs/archive/34dc29b45c5f560c32b65937c265016f526be9fc.tar.gz";
        sha256 = "0p90nlia627hqn14rrs4bpbpn4bb1mjicddhc7av9lpkcy5c3l4h";
      }) { config = { allowUnfree = true; }; }).vscode-extensions;
    })
  ];
}
```

When I open VS Code after switching I get a popup about Git not being found and the terminal is using a basic ZSH instead of my normal powerline goodies, aliases, etc. FYI I do have a number of VSC Extension installed via home-manager.
