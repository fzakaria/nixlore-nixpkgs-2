From: "bergkvist" <bergkvist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MacOS: Python shebang issue
Date: Mon, 21 Feb 2022 17:15:51 +0000
Message-ID: <123067.c1047090131@nixpkgs.nixlore.dev>
In-Reply-To: <123067@nixpkgs.nixlore.dev>
References: <123067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123067#issuecomment-1047090131
X-GitHub-Login: bergkvist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NilsIrl I'm assuming you are using `ruby.withPackages(...)` to set up ruby if you are getting this issue. Now that makeBinaryWrapper has been merged into nixpkgs, you can try this out to see if it solves the problem:
```nix
# shell.nix
{ pkgs ? import <nixpkgs> {} }:
let
  ruby = pkgs.ruby.override { makeWrapper = pkgs.makeBinaryWrapper; };
  rubyPkgs = ruby.withPackages(ps: []);
in
pkgs.mkShell {
  buildInputs = [ rubyPkgs ];
}
```
If it does, I can make a PR to make this the default wrapper for ruby
