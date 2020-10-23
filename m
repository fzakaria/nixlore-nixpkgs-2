From: "Lucus16" <Lucus16@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghdl: fix llvm backend, add passthru.tests
Date: Fri, 23 Oct 2020 18:35:19 +0000
Message-ID: <101423.r515854728@nixpkgs.nixlore.dev>
In-Reply-To: <101423@nixpkgs.nixlore.dev>
References: <101423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101423#pullrequestreview-515854728
X-GitHub-Login: Lucus16
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your `postInstall` hack won't be accepted in nixpkgs. With Nix, compilation and linking is always tricky because the tools assume files can be found in standard places. The generally agreed upon solution is to always use a nix shell. It's a good habit to create a `shell.nix` for each project you work on because it lets you specify dependencies for each project independently. It can be a bit annoying to enter `nix-shell` every time but that's how it is. In this case, something like this would suffice:
```nix
with import <nixpkgs> { };
mkShell { buildInputs = [ ghdl ]; }
```
That said, thanks a lot for catching that `zlib` should indeed be in `propagatedBuildInputs` and for writing a test! I cleaned up a bit (see my other comments) and pushed it to https://github.com/Lucus16/nixpkgs/tree/ghdl-llvm/pkgs/development/compilers/ghdl
