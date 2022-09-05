From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim wrapper fails to build for some plugins
Date: Mon, 05 Sep 2022 07:40:08 +0000
Message-ID: <189804.c1236647207@nixpkgs.nixlore.dev>
In-Reply-To: <189804@nixpkgs.nixlore.dev>
References: <189804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189804#issuecomment-1236647207
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error seems to stem from `gitsigns: git not in path. Aborting setup` ? 
If you add git as a buildInput of gitsigns-nvim in pkgs/applications/editors/vim/plugins/overrides.nix does that fix it ? 
It's kinda strange as I use gitsigns-nvim and dont see it (well I've disabled it last week for another reason).

Also be careful that the "src" you see here
```
  gitsigns-nvim = buildNeovimPlugin {
    pname = "gitsigns.nvim";
    version = "2022-09-01";
    src = fetchFromGitHub {
      owner = "lewis6991";
      repo = "gitsigns.nvim";
      rev = "d7e0bcbe45bd9d5d106a7b2e11dc15917d272c7a";
      sha256 = "1h4gxyamynwygxpqfib2a7sd1xbi6sh8ixg85j6qiaqqpahr0a4k";
    };
    meta.homepage = "https://github.com/lewis6991/gitsigns.nvim/";
  };
```
is not the "src" used by the derivation (a confusing bug I am working on, see https://github.com/NixOS/nixpkgs/pull/178180#issuecomment-1197726116)
