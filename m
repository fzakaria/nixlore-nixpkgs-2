From: "ppenguin" <ppenguin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Refactor platformio fix ide
Date: Mon, 12 Jun 2023 08:56:19 +0000
Message-ID: <237313.c1586885212@nixpkgs.nixlore.dev>
In-Reply-To: <237313@nixpkgs.nixlore.dev>
References: <237313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237313#issuecomment-1586885212
X-GitHub-Login: ppenguin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman @makefu 

I tested the `python` package with the `vscode` extension in this `nix-shell`, and (for the first time) the extension appears to correctly start the server and interact with it.

```nix
{ pkgs ? import /home/jeroen/devel/github.com/ppenguin/nixpkgs {} }:

let
  envname = "platformio-fhs";
  mypython = pkgs.python3.withPackages (ps: with ps; [ platformio ]);
in
(pkgs.buildFHSUserEnv {
  name = envname;
  targetPkgs = pkgs: (with pkgs; [
    arduino-cli avrdude
    platformio-core
    mypython
    zsh
  ]);
  runScript = "zsh";
}).env
```

The above would use a different python env for `platformio-core`, basically having two separate instances of the main functionality, hence the refactoring proposal.

For further integration (see above refactoring ideas) I could use some help, since I'm not entirely sure how to correctly handle outputs offering a complete env in the best way (maybe just the current `chrootenv.nix` with additional `python` env exposure?)
