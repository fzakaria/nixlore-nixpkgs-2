From: "rvolosatovs" <rvolosatovs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim's :ruby is nonfunctional
Date: Mon, 16 Aug 2021 10:03:55 +0000
Message-ID: <91760.c899385516@nixpkgs.nixlore.dev>
In-Reply-To: <91760@nixpkgs.nixlore.dev>
References: <91760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91760#issuecomment-899385516
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Strange, I cannot reproduce this error on the same `nixpkgs` commit

Can you try:
```sh
"$(nix eval --raw nixpkgs.neovim)/bin/nvim-ruby" --version
```
```sh
nvim -u NONE -c ':checkhealth'
```
```sh
nix-shell --pure -p neovim --command "nvim -u NONE -c ':checkhealth'"
``` 

And confirm that these commands produce the same error? Because if they do not, then it means that the issue is somewhere in your environment or config.

Also, do you have any overlays active maybe interacting with ruby or neovim?
