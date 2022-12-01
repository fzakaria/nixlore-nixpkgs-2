From: "will" <will@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ruby-3.2.0-preview2 fails to build
Date: Thu, 01 Dec 2022 05:26:42 +0000
Message-ID: <190612.c1333212780@nixpkgs.nixlore.dev>
In-Reply-To: <190612@nixpkgs.nixlore.dev>
References: <190612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190612#issuecomment-1333212780
X-GitHub-Login: will
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For what it's worth, preview 3 just worked for me (I never tried 2 or 1)
```nix
{ pkgs ? import <nixpkgs> {} }:

let
  ruby = pkgs.ruby.overrideAttrs(attrs: {
    version = "3.2.0-preview3";
    src = pkgs.fetchurl {
      url = "https://cache.ruby-lang.org/pub/ruby/3.2/ruby-3.2.0-preview3.tar.gz";
      hash = "sha256-wEHRSI5icw06ENvnz3o7PkJo3IZ+wg7JkefRYUZkBIc";
    };
    patches = [];
    postPatch = "";
  });
in pkgs.mkShell {
  buildInputs = with pkgs; [
    ruby
  ];
```
```
[nix-shell:/tmp/rb]$ ruby -v
ruby 3.2.0preview3 (2022-12-01) [arm64-darwin21]
```
