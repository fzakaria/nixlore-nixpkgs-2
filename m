From: "COLAMAroro" <COLAMAroro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlang: 2022.20 -> 2023.01
Date: Sat, 07 Jan 2023 20:09:48 +0000
Message-ID: <208787.c1374596138@nixpkgs.nixlore.dev>
In-Reply-To: <208787@nixpkgs.nixlore.dev>
References: <208787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208787#issuecomment-1374596138
X-GitHub-Login: COLAMAroro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've checked if this would produce ecosystems through `grep -irn "vlang" --exclude-dir=.git`. There is only the `vlang` package itself, and the vim language server (which references their own github repo, not the `vlang` package), so no risk of breaking anything else in the nixpkgs

https://github.com/NixOS/nixpkgs/blob/05c56f84c67e9df67046a70898efd3675e6f9ce0/pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix#L1497

```grep
pkgs/top-level/all-packages.nix:15710:  vlang = callPackage ../development/compilers/vlang { };
pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix:1501:      owner = "vlang";
pkgs/applications/editors/vim/plugins/nvim-treesitter/generated.nix:1507:    meta.homepage = "https://github.com/vlang/vls";
pkgs/development/compilers/vlang/default.nix:15:  pname = "vlang";
pkgs/development/compilers/vlang/default.nix:19:    owner = "vlang";
pkgs/development/compilers/vlang/default.nix:27:    owner = "vlang";
pkgs/development/compilers/vlang/default.nix:35:    owner = "vlang";
pkgs/development/compilers/vlang/default.nix:120:      homepage = "https://vlang.io/";
```
