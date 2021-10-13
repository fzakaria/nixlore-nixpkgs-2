From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Expose SDL2 as sdl2 in pkgconfig to maintian consistency with other distros
Date: Wed, 13 Oct 2021 17:00:26 +0000
Message-ID: <141523.c942510095@nixpkgs.nixlore.dev>
In-Reply-To: <141523@nixpkgs.nixlore.dev>
References: <141523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141523#issuecomment-942510095
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```nix
{ pkgs ? import <nixpkgs> { } }:

pkgs.mkShell {
  buildInputs = with pkgs; [
    SDL2
    pkg-config
  ];
}
```
Using this `shell.nix` file for one of my SDL projects allowed the program to compile fine with `exe.linkSystemLibrary("sdl2");`.

However, `pkgconf` didn't work. So I presume the problem is that `pkgconf` doesn't have feature parity with `pkg-config` on Nix for some reason?

Edit: For clarity, I'm using the master branch of Zig, and not `0.8.1`. I don't think it should make a difference, but just thought it was worth mentioning.
