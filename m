From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notcurses: 2.3.8 -> 2.4.0
Date: Mon, 20 Sep 2021 08:22:54 +0000
Message-ID: <133203.c922722207@nixpkgs.nixlore.dev>
In-Reply-To: <133203@nixpkgs.nixlore.dev>
References: <133203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133203#issuecomment-922722207
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dankamongmen if you don't want to buy in the nix ecosystem too much, you can also build it in a docker container: https://nix.dev/tutorials/install-nix#docker

```console
$ git clone git@github.com:NixOS/nixpkgs
$ docker run -it -v $(pwd)/nixpkgs:/nixpkgs nixos/nix
docker> nix-build -I nixpkgs=/nixpkgs -A notcurses
docker> find ./result # this symlink points to the build package
```
