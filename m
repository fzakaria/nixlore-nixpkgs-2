From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 8.2.1719 -> 8.2.3455
Date: Tue, 15 Feb 2022 02:50:42 +0000
Message-ID: <159735.c1039795205@nixpkgs.nixlore.dev>
In-Reply-To: <159735@nixpkgs.nixlore.dev>
References: <159735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159735#issuecomment-1039795205
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lilyball This is what I mean:

![Screen Shot 2022-02-14 at 18 33 39](https://user-images.githubusercontent.com/29217594/153981693-c94e0ff9-badd-474a-bf2a-2796da863142.png)

I see this with a blank `.bashrc` and the following `shell.nix`:

``` nix
{ pkgs ? import /Users/brian/Projects/nixpkgs { } }:
pkgs.mkShell {
  nativeBuildInputs = [
    pkgs.fzf

    (pkgs.macvim.configure {
      packages.myVimPackage = with pkgs.vimPlugins; {
        start = [ fzf-vim ];
      };
    })
  ];
}


```

I notice something similar when executing `fzf` inside a Vim `:terminal`. Maybe some terminal-related config of mine is interfering?
