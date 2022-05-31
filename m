From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.markdown-preview-nvim doesn't build after an update because of a missing node dependency
Date: Tue, 31 May 2022 08:16:17 +0000
Message-ID: <175524.c1141810734@nixpkgs.nixlore.dev>
In-Reply-To: <175524@nixpkgs.nixlore.dev>
References: <175524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175524#issuecomment-1141810734
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

my bad for not seeing this pkgs/development/node-packages/node-packages.nix was manually edited. One more reason to add "generated" in the filename. The changes made afterwards in pkgs/development/node-packages/node-packages.nix should have detected the breakge though (so no nixpkgs-reviews was run ?). 

I've added some checks recently like:
```
    doInstallCheck = true;
    vimCommandCheck = "MinimapToggle";
```
or 
```
    nvimRequireCheck = "plenary";
```
that could help better test the package.
