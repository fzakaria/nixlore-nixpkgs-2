From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Neovim opt packages are put in start directory
Date: Sat, 17 Sep 2022 22:27:01 +0000
Message-ID: <191614.c1250149602@nixpkgs.nixlore.dev>
In-Reply-To: <191614@nixpkgs.nixlore.dev>
References: <191614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191614#issuecomment-1250149602
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so `makeNeovimConfig` is the interface I would like to promote. It accepts as argument an array "plugins" of the form `[ { plugin=far-vim; config = "let g:far#source='rg'"; optional = false; } ]`. 
```
      genPlugin = packageName: {start ? [], opt?[]}:
        start ++ opt;
```
should become
```
      genPlugin = packageName: {start ? [], opt?[]}:
        start ++ (map (p: { plugin = p; optional = true; }) opt);        
```
then you can add a test in pkgs/applications/editors/neovim/tests/default.nix that fails on master but succeeds with your patch. You can run the tests via `nix-build -A neovim.tests ~/nixpkgs`
