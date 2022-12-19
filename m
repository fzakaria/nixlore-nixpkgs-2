From: "donferi" <donferi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vscode, vscodium: 1.73.1 -> 1.74.1
Date: Mon, 19 Dec 2022 20:57:24 +0000
Message-ID: <206007.c1358339934@nixpkgs.nixlore.dev>
In-Reply-To: <206007@nixpkgs.nixlore.dev>
References: <206007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206007#issuecomment-1358339934
X-GitHub-Login: donferi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My vscode loads without extensions in `1.74.1`.

Do I need to change the syntax, I see a comment on the description but I'm not sure if it's related or not. I do something like this on my config:

```nix
{ config, pkgs, lib, ... }:

let
  profileDir = config.home.profileDirectory;
in {
  programs.vscode = {
    enable = true;
    enableUpdateCheck = true;
    enableExtensionUpdateCheck = true;

    mutableExtensionsDir = false;

    keybindings = lib.importJSON ./keybindings.json;
    userSettings = import ./settings.nix { inherit profileDir; };
    userTasks = "";

    extensions = import ./extensions.nix { inherit pkgs; };
  };
}
```

```nix
{ pkgs, ... }:

with pkgs.vscode-extensions;

[
  asvetliakov.vscode-neovim
  bbenoist.nix
  brettm12345.nixfmt-vscode
  dbaeumer.vscode-eslint
] ++ pkgs.vscode-utils.extensionsFromVscodeMarketplace [
  {
    publisher = "chakrounanas";
    name = "turbo-console-log";
    version = "2.6.2";
    sha256 = "0rjc67za0nd34qn7nbyzvxz82a8jkqw9gh36miin2arfi7mircgy";
  };
```
