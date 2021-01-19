From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim-Plugin YouCompleteMe unavailable: Request Vim Compiled with python (3.6.0+) support
Date: Tue, 19 Jan 2021 10:10:20 +0000
Message-ID: <107548.c762741335@nixpkgs.nixlore.dev>
In-Reply-To: <107548@nixpkgs.nixlore.dev>
References: <107548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107548#issuecomment-762741335
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to be fixed on `master` through https://github.com/NixOS/nixpkgs/commit/576a9287941b279fff9684013266bf89aeb68a02. Should that commit be backported to stable @dasJ?

> I tried to change the python with python36, but it does not seem to work.

What have you tried? This works for me:
```nix
(vim_configurable.override {
  python = pkgs.python3;
}).customize {
  # …
}
```
